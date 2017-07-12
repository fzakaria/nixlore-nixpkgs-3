From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unity3D: build or package games fpr NixOS
Date: Wed, 12 Jul 2017 07:10:11 +0000
Message-ID: <27300.c314675770@nixpkgs.nixlore.dev>
In-Reply-To: <27300@nixpkgs.nixlore.dev>
References: <27300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27300#issuecomment-314675770
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not set to `gcc-wrapper/nix-support/dynamic-linker`, it's set to the *contents* of that file. Try doing that instead, assuming `steam-run` on the unmodified binary doesn't work.
