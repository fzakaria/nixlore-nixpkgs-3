From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] serverlessrepo: init at 0.1.6
Date: Wed, 02 Jan 2019 07:21:01 +0000
Message-ID: <53095.rc244671979@nixpkgs.nixlore.dev>
In-Reply-To: <53095.patch.6707b7df700b@nixpkgs.nixlore.dev>
References: <53095@nixpkgs.nixlore.dev> <53095.patch.6707b7df700b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53095#discussion_r244671979
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serverlessrepo/default.nix b/pkgs/development/python-modules/serverlessrepo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [
> +    pyyaml
> +    boto3
> +    six
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Python library with convenience helpers for working with the AWS Serverless Application Repository.";

```suggestion
    description = "A Python library with convenience helpers for working with the AWS Serverless Application Repository";
```

We don't do periods add the end of `description`.
