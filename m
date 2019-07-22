From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot tests: fix globbing in qemu configuration
Date: Mon, 22 Jul 2019 10:47:57 +0000
Message-ID: <65214.c513741339@nixpkgs.nixlore.dev>
In-Reply-To: <65214@nixpkgs.nixlore.dev>
References: <65214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65214#issuecomment-513741339
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh. My initial intention was precisely to save Perl code injection behavior but because I somehow forgot to run non-netboot tests this happened.

I propose to restore the old behavior instead, see https://github.com/NixOS/nixpkgs/pull/65259.
