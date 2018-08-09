From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] treewide: enable working, fix fixable, disable broken tests
Date: Thu, 09 Aug 2018 17:39:41 +0000
Message-ID: <44825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44825
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#33599 ("Run check phase by default"). This is yet another^4 (v2) followup to #39464 ("stdenv: implement most of #33599").

###### Things done

- Writing from a system with these changes applied on top of SLNOS (NotchB) and `doCheckByDefault` set, so I think it should work sane enough on top of Nixpkgs too.
- But I have not built everything this touches yet (in progress) and I still have some patches on the topic that might have influenced my builds, but they need some more work and I'm out of steam on this ATM.

###### Expectations

- When to merge: ASAP, but not earlier than in 24 hours.
- If I'm MIA and this starts conflicting with something just skip conflicting patches from this branch, I'll respin them later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44825
base-commit: b9c8d68452aca58f4588788b78ec2e255f5b6192
