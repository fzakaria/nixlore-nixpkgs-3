From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs manual: more extensible example for allowUnfreePredicate
Date: Thu, 19 May 2016 11:59:53 +0000
Message-ID: <15557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15557
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I propose a small change to the suggested use of `allowUnfreePredicate`.
The proposed function is easily extensible because it contains a list of package names that the user which to white-list.
It's easy, even for a new user, to understand how to tweak this function.
Maybe the use of `allowUnfreePredicate` should be promoted instead of `allowUnfree` (as suggested in #2188).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15557
base-commit: ca717d0d654c11cc59622123251e79bb9ec7142d
