From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Sun, 18 Nov 2018 21:30:21 +0000
Message-ID: <50562.c439727459@nixpkgs.nixlore.dev>
In-Reply-To: <50562@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#issuecomment-439727459
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes, let's get rid of `pc` and just use `unknown`. `pc` was a stupid convenience with no benefit, just added in the 1990s because somebody thought `unknown` looked too scary.
