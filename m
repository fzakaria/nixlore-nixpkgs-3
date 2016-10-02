From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracker: init module
Date: Sun, 02 Oct 2016 23:11:48 +0000
Message-ID: <19176.rc81480392@nixpkgs.nixlore.dev>
In-Reply-To: <19176@nixpkgs.nixlore.dev>
References: <19176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81480392
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -276,6 +276,7 @@
>        telegraf = 256;
>        gitlab-runner = 257;
>        postgrey = 258;
> +      opentracker = 259;

Why does this service need a static uid?
