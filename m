From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: allow zone declaration in nix expression
Date: Sat, 16 May 2020 20:29:57 +0000
Message-ID: <87973.rc426188396@nixpkgs.nixlore.dev>
In-Reply-To: <87973.rc426188065@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev> <87973.rc426188065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973#discussion_r426188396
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -103,15 +265,15 @@ in
>        };
>  
>        listenOn = mkOption {
> -        default = ["any"];

Sorry, i assumed separating them on a commit-level was enough ([this is the diff you are looking for](https://github.com/NixOS/nixpkgs/pull/87973/commits/8bb112aeb3ff58eeda2e8684de1f8d7beae09e55)) Should i close this PR in the meantime?
