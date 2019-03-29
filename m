From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.minio: init at 4.0.11
Date: Fri, 29 Mar 2019 14:51:36 +0000
Message-ID: <54972.rc270443232@nixpkgs.nixlore.dev>
In-Reply-To: <54972.rc268960717@nixpkgs.nixlore.dev>
References: <54972@nixpkgs.nixlore.dev> <54972.rc268960717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54972#discussion_r270443232
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minio/default.nix b/pkgs/development/python-modules/minio/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0rqma8iqwkmxrpmdnkrsr6425r9vgjnbw0j7rp1p13xb1alkjs6q";
> +  };
> +
> +  checkInputs = [ faker mock nose ];
> +  propagatedBuildInputs = [ urllib3 python-dateutil pytz ];
> +
> +  meta = with lib; {
> +    description = "Smple APIs to access any Amazon S3 compatible object storage server";

fixed.
