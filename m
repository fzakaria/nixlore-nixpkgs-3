From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.avro-python3: init at 1.8.2
Date: Thu, 09 Jan 2020 15:43:28 +0000
Message-ID: <77379.rc364810950@nixpkgs.nixlore.dev>
In-Reply-To: <77379.patch.a2a0927269a6@nixpkgs.nixlore.dev>
References: <77379@nixpkgs.nixlore.dev> <77379.patch.a2a0927269a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77379#discussion_r364810950
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/avro-python3/default.nix b/pkgs/development/python-modules/avro-python3/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  };
> +
> +  doCheck = false;        # No such file or directory: './run_tests.py
> +
> +  meta = with stdenv.lib; {
> +    description = "A serialization and RPC framework";
> +    homepage = https://pypi.python.org/pypi/avro-python3/;
> +  };

please add a license and add yourself as a maintainer :)
