From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Initrd size regression
Date: Mon, 30 Mar 2015 16:56:26 +0000
Message-ID: <7085.c87749721@nixpkgs.nixlore.dev>
In-Reply-To: <7085@nixpkgs.nixlore.dev>
References: <7085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7085#issuecomment-87749721
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see why the self reference would cause glibc to be pulled
into the initrd? What does the dependency resolution here? Also, shouldn't
this have been caught in stage-1.nix line 33?

Because glibc depends on them.

—
Reply to this email directly or view it on GitHub
https://github.com/NixOS/nixpkgs/issues/7085#issuecomment-87746869.
