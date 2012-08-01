From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build --run-env broken?
Date: Wed, 01 Aug 2012 14:03:37 +0000
Message-ID: <79.c7428106@nixpkgs.nixlore.dev>
In-Reply-To: <79@nixpkgs.nixlore.dev>
References: <79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79#issuecomment-7428106
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix-build respects your $SHELL setting, so make sure it's bash.
