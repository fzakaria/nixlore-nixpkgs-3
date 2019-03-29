From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.minio: init at 4.0.11
Date: Fri, 29 Mar 2019 14:51:29 +0000
Message-ID: <54972.rc270443180@nixpkgs.nixlore.dev>
In-Reply-To: <54972.rc268960919@nixpkgs.nixlore.dev>
References: <54972@nixpkgs.nixlore.dev> <54972.rc268960919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54972#discussion_r270443180
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minio/default.nix b/pkgs/development/python-modules/minio/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  checkInputs = [ faker mock nose ];
> +  propagatedBuildInputs = [ urllib3 python-dateutil pytz ];
> +
> +  meta = with lib; {
> +    description = "Smple APIs to access any Amazon S3 compatible object storage server";
> +    homepage = https://github.com/minio/minio-py;
> +    maintainers = with maintainers; [ peterromfeldhk ];
> +    license = with licenses; [ asl20 ];

fixed.
