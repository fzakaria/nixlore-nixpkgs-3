From: "AerialX" <AerialX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] TI MSP430 cross compiling
Date: Tue, 26 Mar 2019 17:13:09 +0000
Message-ID: <58330.c476753427@nixpkgs.nixlore.dev>
In-Reply-To: <58330@nixpkgs.nixlore.dev>
References: <58330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58330#issuecomment-476753427
X-GitHub-Login: AerialX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As in do I personally need gcc/binutils in the cache? It'd be nice but if I'm the only one who cares I can always set up my own builds to cachix or something.

If "you" as in the world/nixpkgs... These parts are like AVR, the main goal here is just to be able to set up a cross gcc and dev environment - you don't run linux on them and don't expect to run actual packages/binaries either.
