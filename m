From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: init at 0.7.0-beta
Date: Mon, 22 Jul 2019 13:32:28 +0000
Message-ID: <65263.rc305846271@nixpkgs.nixlore.dev>
In-Reply-To: <65263.patch.cd508010731d@nixpkgs.nixlore.dev>
References: <65263@nixpkgs.nixlore.dev> <65263.patch.cd508010731d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65263#discussion_r305846271
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/lnd.nix b/pkgs/applications/altcoins/lnd.nix
> @@ -0,0 +1,23 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  name = "lnd-${version}";

```suggestion
  pname = "lnd";
```
