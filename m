From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: 2.6.3 -> 3.9.1
Date: Sun, 17 Sep 2017 07:08:13 +0000
Message-ID: <29404.rc139303457@nixpkgs.nixlore.dev>
In-Reply-To: <29404.patch.8ae1c6c7aca8@nixpkgs.nixlore.dev>
References: <29404@nixpkgs.nixlore.dev> <29404.patch.8ae1c6c7aca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29404#discussion_r139303457
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc/default.nix b/pkgs/development/python-modules/pyobjc/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16bng6960c1m57nnh1l09ycnyimrqzw9mx9pnyjxn5zzm5kalr37";
> +  };
> +
> +  meta = {
> +    description = "A bridge between the Python and Objective-C programming languages";
> +    license = stdenv.lib.licenses.mit;

`undefined variable ‘stdenv’ at /nix/store/9nl1fs575ayk3hk1bjymp03plh84wnrp-quodlibet.tar.gz/pkgs/development/python-modules/pyobjc/default.nix:16:24`

Please do test.
