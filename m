From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: patch CVE-2016-0728 [security, local privilege escalation]
Date: Wed, 20 Jan 2016 18:48:54 +0000
Message-ID: <12492.c173322074@nixpkgs.nixlore.dev>
In-Reply-To: <12492@nixpkgs.nixlore.dev>
References: <12492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12492#issuecomment-173322074
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most usages of `fetchpatch` at present are from git repositories, so using it would be consistent. And @vcunat used a patch from Fedora for fontforge: https://github.com/NixOS/nixpkgs/blame/master/pkgs/tools/misc/fontforge/default.nix
