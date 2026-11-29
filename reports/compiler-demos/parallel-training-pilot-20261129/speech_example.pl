% Generated categorical evidence and explicit supported/refuted/unknown composition.
nn(relation_net,[tensor(features(O))],Z,[supported,refuted,unknown]) :: learned_status(O,Z).
status(o_06aa9d5f9f48447b6f46,Z) :- learned_status(o_06aa9d5f9f48447b6f46,Z).
status(o_94451c8034bb41194991,Z) :- learned_status(o_94451c8034bb41194991,Z).
and_state(supported,supported,supported).
and_state(supported,refuted,refuted).
and_state(supported,unknown,unknown).
and_state(refuted,supported,refuted).
and_state(refuted,refuted,refuted).
and_state(refuted,unknown,refuted).
and_state(unknown,supported,unknown).
and_state(unknown,refuted,refuted).
and_state(unknown,unknown,unknown).
or_state(supported,supported,supported).
or_state(supported,refuted,supported).
or_state(supported,unknown,supported).
or_state(refuted,supported,supported).
or_state(refuted,refuted,refuted).
or_state(refuted,unknown,unknown).
or_state(unknown,supported,supported).
or_state(unknown,refuted,unknown).
or_state(unknown,unknown,unknown).
evidence_state(supported,supported,supported).
evidence_state(supported,refuted,unknown).
evidence_state(supported,unknown,supported).
evidence_state(refuted,supported,unknown).
evidence_state(refuted,refuted,refuted).
evidence_state(refuted,unknown,refuted).
evidence_state(unknown,supported,supported).
evidence_state(unknown,refuted,refuted).
evidence_state(unknown,unknown,unknown).
not_state(supported,refuted).
not_state(refuted,supported).
not_state(unknown,unknown).
node(n1,Z) :- status(o_06aa9d5f9f48447b6f46,Z).
node(n2,Z) :- status(o_94451c8034bb41194991,Z).
node(n3,unknown).
node(n0_fold0,Z) :- node(n1,A), node(n2,B), or_state(A,B,Z).
node(n0,Z) :- node(n0_fold0,A), node(n3,B), or_state(A,B,Z).
verdict(c_f20f9a2c7b4de247,Z) :- node(n0,Z).
query(verdict(c_f20f9a2c7b4de247,supported)).
query(verdict(c_f20f9a2c7b4de247,refuted)).
query(verdict(c_f20f9a2c7b4de247,unknown)).
