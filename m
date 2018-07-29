From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nix-daemon: default `nix.useSandbox` to `true`.
Date: Sun, 29 Jul 2018 09:23:18 +0000
Message-ID: <44190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44190
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After some discussions on IRC we thought that enabling sanboxing per default might be a good idea. The initial concern was the comment about a performance penalty when using sandboxing. The penalty is supposedly only significant during the startup of build. IMHO the gained level of security does warrant the extra bit of slowness.

Please leave you opinions here.

There was a recent rephrasing of the `description` of said option with f098e60ecfe9f2d7b1d51a58e00a09656099b342. It would be great to know if that also originated from thoughts of enabling it. (CC @LnL7 @bbarker)

CC those people involved in the discussion on IRC: @manveru @cleverca22 

CC some of the people that might know more about the impact: @edolstra @LnL7 @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44190
base-commit: 846d8f8305192dcc3a63139102698b4ac6b9ef9f
