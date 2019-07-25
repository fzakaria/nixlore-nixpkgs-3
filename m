From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split buildPythonPackage into setup hooks
Date: Thu, 25 Jul 2019 09:14:29 +0000
Message-ID: <64997.rc307194499@nixpkgs.nixlore.dev>
In-Reply-To: <64997.patch.ac8b8d851f3a@nixpkgs.nixlore.dev>
References: <64997@nixpkgs.nixlore.dev> <64997.patch.ac8b8d851f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64997#discussion_r307194499
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/flit-build-hook.sh b/pkgs/development/interpreters/python/hooks/flit-build-hook.sh
> @@ -0,0 +1,15 @@
> +# Setup hook for flit
> +echo "Sourcing flit-build-hook"

These are for debugging I think?
