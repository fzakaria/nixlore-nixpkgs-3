From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc wrapper has undeclared runtime dependency on coreutils in PATH
Date: Fri, 19 Feb 2016 22:05:55 +0000
Message-ID: <11307.c186429419@nixpkgs.nixlore.dev>
In-Reply-To: <11307@nixpkgs.nixlore.dev>
References: <11307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11307#issuecomment-186429419
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderspapitto i think gcc is intended to be used from stdenv ... could you try it with `${stdenv}/bin/gcc`?
