From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.18.0 -> 0.19.0
Date: Wed, 31 Oct 2018 10:18:12 +0000
Message-ID: <49250.c434633420@nixpkgs.nixlore.dev>
In-Reply-To: <49250@nixpkgs.nixlore.dev>
References: <49250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49250#issuecomment-434633420
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@royneary You need to add the `HOME=$TMPDIR` fix to the other nim packages as well.

@GrahamcOfBorg build nrpl

(`mosdepth` doesn't seem to compile with the new version.)
