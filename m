From: "kim0" <kim0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 2.6.4.2 -> 2.9.3.1
Date: Wed, 27 Dec 2017 14:37:52 +0000
Message-ID: <33104.rc158821532@nixpkgs.nixlore.dev>
In-Reply-To: <33104.rc158805821@nixpkgs.nixlore.dev>
References: <33104@nixpkgs.nixlore.dev> <33104.rc158805821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33104#discussion_r158821532
X-GitHub-Login: kim0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-ltc/default.nix b/pkgs/applications/misc/electrum-ltc/default.nix
> @@ -23,6 +23,7 @@ python2Packages.buildPythonApplication rec {
>      protobuf
>      dnspython
>      jsonrpclib
> +    pyaes

Good catch .. I'll remove slowaes.
wrt PySocks, is there any syntax to define a version (>=1.6.6) .. or should I just list its name and grab latest ?
