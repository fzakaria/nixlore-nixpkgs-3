From: "allgreed" <allgreed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Docs] Add a hint on Virtualbox machine setup
Date: Wed, 09 Oct 2019 22:52:39 +0000
Message-ID: <70886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70886
X-GitHub-Login: allgreed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default VMSVGA is set, which causes failure upon X startup.

###### Motivation for this change
I've wasted too much time on this while trying out NixOS on Virtualbox. Hope no one else will.

###### Things done
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70886
base-commit: 1f5fa9a8298ec7411431da981b4f1a79e10f2a8e
