From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow nix-env -i to be interrupted using Control-C
Date: Wed, 05 Nov 2014 15:37:27 +0000
Message-ID: <2608.c61825818@nixpkgs.nixlore.dev>
In-Reply-To: <2608@nixpkgs.nixlore.dev>
References: <2608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2608#issuecomment-61825818
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But Nix's SIGINT/SIGTERM handler will kill the process group.
