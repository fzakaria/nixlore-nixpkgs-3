From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: fix setup and nixos test
Date: Mon, 14 May 2018 23:02:07 +0000
Message-ID: <40522.rc188123760@nixpkgs.nixlore.dev>
In-Reply-To: <40522.patch.c769f9b866a6@nixpkgs.nixlore.dev>
References: <40522@nixpkgs.nixlore.dev> <40522.patch.c769f9b866a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40522#discussion_r188123760
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nexus.nix b/nixos/tests/nexus.nix
> @@ -6,29 +6,27 @@
>  import ./make-test.nix ({ pkgs, ...} : {

Please update/clarify the comments at the top of this file describing what this test does (github doesn't let me comment on lines not changed by this PR).
