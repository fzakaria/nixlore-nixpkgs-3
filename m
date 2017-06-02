From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New coq head
Date: Fri, 02 Jun 2017 07:49:49 +0000
Message-ID: <26180.c305715893@nixpkgs.nixlore.dev>
In-Reply-To: <26180@nixpkgs.nixlore.dev>
References: <26180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26180#issuecomment-305715893
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the *name* of the `coq_HEAD` package should be different (the [manual](http://nixos.org/nixpkgs/manual/#sec-package-naming) and current practice suggest `coq-git` or `coq-unstable`). Otherwise, update commands like `nix-env -u` will propose to install `coq_HEAD` instead of `coq`.
