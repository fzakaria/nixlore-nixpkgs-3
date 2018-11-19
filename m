From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/test/nixos-functions: use dummy versioning
Date: Mon, 19 Nov 2018 19:37:22 +0000
Message-ID: <50774.c440015915@nixpkgs.nixlore.dev>
In-Reply-To: <50774@nixpkgs.nixlore.dev>
References: <50774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50774#issuecomment-440015915
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But those variables influence drvpath and outpath of the NixOS top-level system derivation, which influences the derivation paths of those tests.

If you look at what OfBorg reports lately, you'll notice that it reports 1-10 linux changes for noop PRs. This will fix that.
