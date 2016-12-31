From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stack exec` fails to find installed executables (nix support enabled)
Date: Sat, 31 Dec 2016 21:58:44 +0000
Message-ID: <21494.c269883300@nixpkgs.nixlore.dev>
In-Reply-To: <21494@nixpkgs.nixlore.dev>
References: <21494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21494#issuecomment-269883300
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that `/nix/store/68vxqg3nch8v0lbni3h2kabbzyzn7fps-ghc-8.0.1-with-packages/bin` isn't in the list of path components printed out by stack. Do you have `nix: enable: true` set?

also see my comment https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-269883229 for how I would recommend to deal with this
