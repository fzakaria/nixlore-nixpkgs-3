From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack --nix" can't link postgresql-simple in recent versions of Nixpkgs
Date: Sun, 07 Aug 2016 13:28:34 +0000
Message-ID: <17575.c238082367@nixpkgs.nixlore.dev>
In-Reply-To: <17575@nixpkgs.nixlore.dev>
References: <17575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17575#issuecomment-238082367
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the build succeeds when stack is not used, set up according to the instructions in the [Nixpkgs Manual](https://nixos.org/nixpkgs/manual/#how-to-build-a-stand-alone-project).

Here is a gist containing the two configurations: https://gist.github.com/rvl/568cfe42ce13b026b9d2355c6e328e3f
