---- MODULE Contract ----
\* sync: 3dd72ef1afa59d6b9f6971308095074285d0462e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@3dd72ef
\* anchor accepted: verification/model.k:6@3dd72ef
\* anchor post: verification/model.k:6@3dd72ef
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,11,12,16}
Observed == {6,7,8,11,12,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@3dd72ef
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
