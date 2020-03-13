From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pysolfc: 2.6.4 -> 2.8.0
Date: Fri, 13 Mar 2020 04:37:34 +0000
Message-ID: <82183.rc392026861@nixpkgs.nixlore.dev>
In-Reply-To: <82183.patch.bf11b51df635@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev> <82183.patch.bf11b51df635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183#discussion_r392026861
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycotap/default.nix b/pkgs/development/python-modules/pycotap/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "f938ecd4931ccd19d9598fb633d5eabb7938f08b84717315e52526aa6277c9ec";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://el-tramo.be/pycotap;

rfc 45
```suggestion
    homepage = "https://el-tramo.be/pycotap";
```
