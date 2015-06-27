From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS cross-compile support
Date: Sat, 27 Jun 2015 22:02:17 +0000
Message-ID: <4963.c116157430@nixpkgs.nixlore.dev>
In-Reply-To: <4963@nixpkgs.nixlore.dev>
References: <4963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4963#issuecomment-116157430
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you ever come up with a way to cross-compile Nix?

If only Nix could be stripped of its many dependencies for the porting use-case. One idea I'm thinking about is to use Buildroot to build Nix's dependencies and Nix and then off to the races in the Qemu or maybe even compile on a development board with lots of RAM. If you had enough of them to use as build slaves it could go pretty quick to build a full NixOS.
