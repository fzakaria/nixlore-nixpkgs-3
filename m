From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.effect: 0.11.0 -> 0.12.0
Date: Sun, 02 Dec 2018 16:20:52 +0000
Message-ID: <51381.rc238104820@nixpkgs.nixlore.dev>
In-Reply-To: <51381.patch.ffb5ebe9e005@nixpkgs.nixlore.dev>
References: <51381@nixpkgs.nixlore.dev> <51381.patch.ffb5ebe9e005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51381#discussion_r238104820
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/effect/default.nix b/pkgs/development/python-modules/effect/default.nix
> @@ -24,10 +24,8 @@ buildPythonPackage rec {
>      attrs
>    ];
>    checkPhase = ''
> -    pytest .
> +    py.test

Please prefer `pytest` instead of `py.test` see https://stackoverflow.com/questions/39495429/py-test-vs-pytest-command
