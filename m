From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.msgpack: 0.6.2 -> 1.0.0
Date: Wed, 26 Feb 2020 13:15:20 +0000
Message-ID: <80934.c591419845@nixpkgs.nixlore.dev>
In-Reply-To: <80934@nixpkgs.nixlore.dev>
References: <80934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80934#issuecomment-591419845
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also, this appears to cause a fair number of regression in master, if it's just needed by just one program, you can override the python package set when calling into python. (e.g. for the vimplugin)

This is literally the problem Nix is supposed to fix
