From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split buildPythonPackage into setup hooks
Date: Thu, 25 Jul 2019 13:45:10 +0000
Message-ID: <64997.rc307303235@nixpkgs.nixlore.dev>
In-Reply-To: <64997.rc307194499@nixpkgs.nixlore.dev>
References: <64997@nixpkgs.nixlore.dev> <64997.rc307194499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64997#discussion_r307303235
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/flit-build-hook.sh b/pkgs/development/interpreters/python/hooks/flit-build-hook.sh
> @@ -0,0 +1,15 @@
> +# Setup hook for flit
> +echo "Sourcing flit-build-hook"

Yes, they are. I think it would be good if the stdenv would output a bit more what it is doing.
