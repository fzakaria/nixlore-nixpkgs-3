From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] glib-networking: clean up & add installed tests
Date: Tue, 03 Sep 2019 02:46:22 +0000
Message-ID: <67957.c527283067@nixpkgs.nixlore.dev>
In-Reply-To: <67957@nixpkgs.nixlore.dev>
References: <67957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67957#issuecomment-527283067
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, why does `libsoup` have?
> 
> https://github.com/NixOS/nixpkgs/blob/0c52651bb73c3c8b7446803dcc4229f9c3bfbc22/pkgs/development/libraries/libsoup/default.nix#L34
> 
> (in passthru)

I suspect that is because we cannot add wrappers to libraries and we wanted to add TLS support to libsoup.
