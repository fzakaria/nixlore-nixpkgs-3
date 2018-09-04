From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Tue, 04 Sep 2018 19:56:37 +0000
Message-ID: <45970.rc215046682@nixpkgs.nixlore.dev>
In-Reply-To: <45970.rc214613813@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev> <45970.rc214613813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#discussion_r215046682
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/skaware/build-skaware-package.nix b/pkgs/build-support/skaware/build-skaware-package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  '';
> +
> +
> +in stdenv.mkDerivation {
> +  name = "${pname}-${version}";
> +
> +  src = fetchgit {
> +    url = "git://git.skarnet.org/${pname}";

Done.
