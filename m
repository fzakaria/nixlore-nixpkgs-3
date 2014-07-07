From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix nix-prefetch-zip
Date: Mon, 07 Jul 2014 10:16:45 +0000
Message-ID: <3199.c48161820@nixpkgs.nixlore.dev>
In-Reply-To: <3199@nixpkgs.nixlore.dev>
References: <3199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3199#issuecomment-48161820
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an unpushed fix to stdenv/fetchzip that gets rid of the removal of `.zip` and `.tar.gz`, which makes this PR unnecessary.
