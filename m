From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update atom
Date: Wed, 10 Aug 2016 01:29:24 +0000
Message-ID: <17611.c238741791@nixpkgs.nixlore.dev>
In-Reply-To: <17611@nixpkgs.nixlore.dev>
References: <17611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17611#issuecomment-238741791
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@despairblue You're likely on 16.09 if `nix.useChroot` does not exist. Try `nix.useSandbox`.
The nox command you can literally copy/paste and run.
As to the third "No idea": With Atom, building and installing (with a quick version check in the About box) is generally fine.
