From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal: improve triaging workflow
Date: Fri, 01 Jul 2016 05:34:49 +0000
Message-ID: <16635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16635
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Current state

We have a high flow of issues, few triagers that results in many forgotten/oudated issues and an always increasing number of issues.
This is not healthy for the project, and improving triaging could only bring benefits.
## Propositions
### Add triaging guidelines

Looking around, I found that angular.js has a [triaging.md](https://github.com/angular/angular.js/blob/master/TRIAGING.md) with guidelines for triaging.
It could be a good starting point to set triaging guidelines in nixpkgs.
### Call for more triagers

At the moment, there are only a few triagers. They cannot catch with the high flow and number of issues that a project like nixpkgs get.
We could get bring more focus on this part of contributing by for example sending mail on the ML and give more people the rights required for triaging.
### Increase responsibility

On the 1222 opened issues, 1117 are unassigned.
Assigning more issues would improve responsibility, and hopefully get issues closed faster.
### Reduce the number of issues

We have too much issues compared to the available resources.
And many of the issues are outdated and inactive.
Until we get a realistic issue number, I propose a more aggressive policy, specially on old and inactive issues.
For example, any issue that is not an enhancement and is inactive for more than 2 months without an assignee or a related PR, could be closed. (and reopened if someone show interest in it of course)
### Add priority labels

We have a high number of issues and github issue tracker make it easy to overlook older important issues.
Priority labels could be a way to bring focus on more important issues.
## List
- [ ] add triaging guidelines in a `triaging.md`
- [ ] call for more triagers
- [ ] reduce issues number
- [ ] add priority labels
- [ ] increase responsibility

Feedback is welcomed.

cc @joachifm @domenkozar @FRidh @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16635
