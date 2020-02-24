From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Allow others to read the directory
Date: Mon, 24 Feb 2020 07:05:43 +0000
Message-ID: <78113.c590190671@nixpkgs.nixlore.dev>
In-Reply-To: <78113@nixpkgs.nixlore.dev>
References: <78113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78113#issuecomment-590190671
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

merging this for now to have a fix.
we should backport this to 20.03 probably

I will try to rewrite some stuff to not rely on a preStart script and maybe do this via activationScript or some other way to address the complains in: https://github.com/NixOS/nixpkgs/issues/55161
