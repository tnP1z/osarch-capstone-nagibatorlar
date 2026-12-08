# Runbooks

Three runbooks: one Windows failure, one Linux failure, one network failure.
Named `01-<failure>.md`, `02-<failure>.md`, `03-<failure>.md`.
At the defence the examiner causes one of these failures live, and a team member
who did NOT write that runbook fixes it by following the runbook.

Every runbook has exactly these five sections:

```
# <Failure name>

## Symptom
What the user sees and reports.

## Confirm
Commands to run, with the output you expect when the fault is present.

## Fix
Exact commands, in order.

## Verify
How you know it is fixed.

## Escalate
What to do if the fix doesn't work.
```

| File | Failure | Author |
|---|---|---|
| 01-… | Windows: … | Tolganay |
| 02-… | Linux: … | Marzhan |
| 03-… | Network: … | Kadirzhan |
