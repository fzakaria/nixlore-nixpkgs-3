From: "imz" <imz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tcl: 8.5.15 -> 8.6.4
Date: Fri, 24 Apr 2015 18:21:13 +0000
Message-ID: <7353.c96024120@nixpkgs.nixlore.dev>
In-Reply-To: <7353@nixpkgs.nixlore.dev>
References: <7353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7353#issuecomment-96024120
X-GitHub-Login: imz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington

Is it correct that [the revision in staging](https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/interpreters/tcl/default.nix#L25) has `libdir = "lib/tcl8.5";` whereas the new version is 8.6.

This suggested patch had `libdir` being changed, too.
