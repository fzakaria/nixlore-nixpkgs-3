From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: Use same derivation whether cross compiling or not
Date: Tue, 27 Jun 2017 00:44:32 +0000
Message-ID: <26883.r46420423@nixpkgs.nixlore.dev>
In-Reply-To: <26883@nixpkgs.nixlore.dev>
References: <26883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26883#pullrequestreview-46420423
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nix-build ./pkgs/top-level/release-cross.nix -A bootstrapTools.aarch64` gives me:

````
error: syntax error, unexpected $end, expecting ')', at /home/tmtynkky/opt/nixpkgs/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix:23:2
````
