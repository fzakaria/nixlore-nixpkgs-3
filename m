From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv cannot be built with keepDebugInfo
Date: Sat, 27 Jun 2020 15:53:51 +0000
Message-ID: <64980.c650578099@nixpkgs.nixlore.dev>
In-Reply-To: <64980@nixpkgs.nixlore.dev>
References: <64980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64980#issuecomment-650578099
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chkno I believe glibc is already built with debug symbols (I see it has a `debug` output). On NixOS it should be sufficient to enable `environment.enableDebugInfo` to get those installed. Not sure about nix on non-NixOS.
