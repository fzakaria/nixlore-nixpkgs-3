From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhubctl: init at unstable-2019-07-31
Date: Tue, 20 Aug 2019 09:53:35 +0000
Message-ID: <67053.rc315603635@nixpkgs.nixlore.dev>
In-Reply-To: <67053.patch.e06d89ab598a@nixpkgs.nixlore.dev>
References: <67053@nixpkgs.nixlore.dev> <67053.patch.e06d89ab598a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67053#discussion_r315603635
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uhubctl/default.nix b/pkgs/tools/misc/uhubctl/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv
> +, fetchFromGitHub
> +, libusb
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "uhubctl";
> +  version = "2.0.0-dev-1961aa0";

```suggestion
  version = "unstable-2019-08-20";
```

As per https://nixos.org/nixpkgs/manual/#sec-package-naming
