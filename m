From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telepresence: 0.93 -> 0.101
Date: Mon, 05 Aug 2019 10:47:15 +0000
Message-ID: <66054.rc310544553@nixpkgs.nixlore.dev>
In-Reply-To: <66054.patch.02a1182de3f3@nixpkgs.nixlore.dev>
References: <66054@nixpkgs.nixlore.dev> <66054.patch.02a1182de3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66054#discussion_r310544553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
> @@ -11,19 +11,19 @@ let
>        leaveDotGit = true;

This line is actually evil as it likely can break checksums. Why is it required?
