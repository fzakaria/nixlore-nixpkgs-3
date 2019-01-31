From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.minio: init at 4.0.11
Date: Thu, 31 Jan 2019 04:01:47 +0000
Message-ID: <54972.rc252528536@nixpkgs.nixlore.dev>
In-Reply-To: <54972.patch.364cbd088ef5@nixpkgs.nixlore.dev>
References: <54972@nixpkgs.nixlore.dev> <54972.patch.364cbd088ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54972#discussion_r252528536
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minio/default.nix b/pkgs/development/python-modules/minio/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1zcz00i2f1zxfdy5gd0ynjv7wy9cdiqvr6xapjq516hjgwfqcl2v";
> +  };
> +
> +  propagatedBuildInputs = [ urllib3 python-dateutil pytz ];
> +
> +  meta = with lib; {
> +    description = "The Minio Python Client SDK provides simple APIs to access any Amazon S3 compatible object storage server";

Other meta attributes that are good to have are
- homepage
- maintainers



> https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
