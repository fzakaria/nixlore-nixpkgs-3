From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] smokeping: Allow customization of cgiurl and imgurl
Date: Tue, 03 Jan 2017 22:16:40 +0000
Message-ID: <21625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21625
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to override cgiurl and imgurl completely without having to supply the whole configuration (in order to expose smokeping via a reverse proxy on an https:// URL on a different port than smokeping is configured)
I believe the changes to be backwards compatible as the new options defaults to the old values.

/cc @cransom 

###### Things done

- [x] Using changed code in test deployment without any notable issues
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21625
base-commit: 663048f37849667f84bb1d941132369eff6e630f
