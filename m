From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kexec-tools arch purity problem
Date: Mon, 24 Jun 2019 22:14:44 +0000
Message-ID: <56290.c505201956@nixpkgs.nixlore.dev>
In-Reply-To: <56290@nixpkgs.nixlore.dev>
References: <56290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56290#issuecomment-505201956
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried:
```
nix-build '<nixpkgs>' -A kexectools --argstr system armv7l-linux --extra-platforms armv7-linux
```
