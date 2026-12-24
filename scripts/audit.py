"""Reject unexpected axioms in the declared initial lemma audit."""
import re
import sys
from pathlib import Path

text = Path(sys.argv[1]).read_text()
allowed = {'propext', 'Classical.choice', 'Quot.sound'}
rows = re.findall(r"depends on axioms: \[([^\]]*)\]", text)
no_axioms = re.findall(r"does not depend on any axioms", text)
assert len(rows) + len(no_axioms) == 8, 'Expected exactly eight audit entries'
for row in rows:
    names = {x.strip() for x in row.split(',') if x.strip()}
    assert names <= allowed, f'Unexpected axioms: {names - allowed}'
print('Initial lemmas: standard axioms only. Main extremal claim not proved.')
