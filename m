From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tychus application
Date: Mon, 26 Nov 2018 10:37:52 +0000
Message-ID: <51047.rc236199653@nixpkgs.nixlore.dev>
In-Reply-To: <51047.patch.b200613f4e33@nixpkgs.nixlore.dev>
References: <51047@nixpkgs.nixlore.dev> <51047.patch.b200613f4e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51047#discussion_r236199653
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tychus/default.nix b/pkgs/development/tools/tychus/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "02ybxjsfga89gpg0k21zmykhhnpx1vy3ny8fcwj0qsg73i11alvw";
> +  };
> +
> +
> +  buildFlags = "--tags release";
> +
> +  meta = {
> +    description = "Command line utility to live-reload your application.";

```suggestion
    description = "Command line utility to live-reload your application";
```
as per manual guidelines https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
