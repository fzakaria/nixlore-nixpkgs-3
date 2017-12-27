From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 2.6.4.2 -> 2.9.3.1
Date: Wed, 27 Dec 2017 12:16:59 +0000
Message-ID: <33104.rc158805821@nixpkgs.nixlore.dev>
In-Reply-To: <33104.patch.298798bcd65a@nixpkgs.nixlore.dev>
References: <33104@nixpkgs.nixlore.dev> <33104.patch.298798bcd65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33104#discussion_r158805821
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-ltc/default.nix b/pkgs/applications/misc/electrum-ltc/default.nix
> @@ -23,6 +23,7 @@ python2Packages.buildPythonApplication rec {
>      protobuf
>      dnspython
>      jsonrpclib
> +    pyaes

Seems like `pyaes` [replaced](https://github.com/pooler/electrum-ltc/commit/e1515743cdc52a068798b86ef4529def2b802ad8#diff-2eeaed663bd0d25b7e608891384b7298) `slowaes`.
