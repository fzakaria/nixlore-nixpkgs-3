From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get rid of all `with { inherit... }` and just used `let inherit...`
Date: Thu, 30 Mar 2017 07:14:28 +0000
Message-ID: <24465.rc108854937@nixpkgs.nixlore.dev>
In-Reply-To: <24465.patch.4c0d7da18373@nixpkgs.nixlore.dev>
References: <24465@nixpkgs.nixlore.dev> <24465.patch.4c0d7da18373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24465#discussion_r108854937
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
> @@ -10,7 +10,7 @@ let
>    version = "2.92";
>  in

this one can be merged
