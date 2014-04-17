From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify kernel build
Date: Thu, 17 Apr 2014 12:54:39 +0000
Message-ID: <2296.c40710494@nixpkgs.nixlore.dev>
In-Reply-To: <2296@nixpkgs.nixlore.dev>
References: <2296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2296#issuecomment-40710494
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's used for example by the qemu module, and its primary purpose is to ensure (fail early) that the kernel (which can use an arbitrary configuration) can actually support the options being enabled. Additionally it's used by the minimal kernel tests to test nixos with the most basic kernel allowed by the configuration.
