From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-logstash: init at 0.4.6
Date: Thu, 31 Jan 2019 09:09:13 +0000
Message-ID: <54975.rc252583904@nixpkgs.nixlore.dev>
In-Reply-To: <54975.patch.fedc7d09cd77@nixpkgs.nixlore.dev>
References: <54975@nixpkgs.nixlore.dev> <54975.patch.fedc7d09cd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54975#discussion_r252583904
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-logstash/default.nix b/pkgs/development/python-modules/python-logstash/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "13763yx0k655y0c8gxv7jj6cqp45zypx2fmnc56jnn9zz1fkx50h";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python logging handler for Logstash";
> +    homepage = "https://github.com/vklochan/python-logstash";

```suggestion
    homepage = https://github.com/vklochan/python-logstash;
```
