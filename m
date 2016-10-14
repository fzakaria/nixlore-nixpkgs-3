From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initialize Hound package / module
Date: Fri, 14 Oct 2016 14:16:14 +0000
Message-ID: <19498.rc83430213@nixpkgs.nixlore.dev>
In-Reply-To: <19498.patch.6c7a605714b8@nixpkgs.nixlore.dev>
References: <19498@nixpkgs.nixlore.dev> <19498.patch.6c7a605714b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19498#discussion_r83430213
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -276,6 +276,7 @@
>        telegraf = 256;
>        gitlab-runner = 257;
>        postgrey = 258;
> +      hound = 259;

What sort of data does `hound` generate? Is it not sufficient to ensure eventually consistent ownership via `preStart` or similar mechanisms?
