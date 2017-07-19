From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv for nix-shell is broken on master
Date: Wed, 19 Jul 2017 15:03:47 +0000
Message-ID: <27493.c316416484@nixpkgs.nixlore.dev>
In-Reply-To: <27493@nixpkgs.nixlore.dev>
References: <27493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27493#issuecomment-316416484
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just have the Nix bash code be explicit about which bash it wants (e.g., in the shebang) when it wants to use recent features? I hate stuff (and it seems anti-Nix-ish) that implicitly depends on stuff being set up correctly in the environment.

cc @Ericson2314
