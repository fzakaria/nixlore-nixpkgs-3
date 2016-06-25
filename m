From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] minecraft-server: 1.9.4 -> 1.10.2
Date: Sat, 25 Jun 2016 10:46:10 +0000
Message-ID: <16493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16493
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Just an update, tested by rebuilding my whole system and playing minecraft.
Also added the "preferLocalBuild"-option, as it's just consisting of an installPhase, to ease hydras job.
###### Things done
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16493
base-commit: 045cd10e77bd1e09d153e77d290ed5102c72ca70
