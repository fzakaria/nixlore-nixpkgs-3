From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Mon, 03 Sep 2018 09:13:17 +0000
Message-ID: <45970.rc214622700@nixpkgs.nixlore.dev>
In-Reply-To: <45970.rc214613813@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev> <45970.rc214613813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#discussion_r214622700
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

Yes, I believe we can switch to `https`. I didn’t have time to do that yesterday.
