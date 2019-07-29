From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Mon, 29 Jul 2019 16:53:08 +0000
Message-ID: <65397.rc308332596@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc308010962@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc308010962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308332596
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/sympa/default.nix b/pkgs/servers/mail/sympa/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +let
> +  pname = "sympa";
> +  version = "6.2.44";
> +in
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {

~Working on this.~ Is building from git generally preferred to building from release tarballs?
