From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Python: several fixes (2)
Date: Tue, 05 Sep 2017 10:09:45 +0000
Message-ID: <29009.rc136946370@nixpkgs.nixlore.dev>
In-Reply-To: <29009.patch.ea0c1c1bfd8d@nixpkgs.nixlore.dev>
References: <29009@nixpkgs.nixlore.dev> <29009.patch.ea0c1c1bfd8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29009#discussion_r136946370
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coveralls/default.nix b/pkgs/development/python-modules/coveralls/default.nix
> @@ -24,7 +26,8 @@ buildPythonPackage rec {
>    buildInputs = [
>      mock
>      sh
> -    pytest_27
> +    pytest
> +    pytestrunner
>      git
>    ];

```
checkInputs = [ pytest pytestrunner mock ];
```
