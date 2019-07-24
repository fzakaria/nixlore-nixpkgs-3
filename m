From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.1.5 -> 1.1.6
Date: Wed, 24 Jul 2019 06:51:28 +0000
Message-ID: <65315.c514504435@nixpkgs.nixlore.dev>
In-Reply-To: <65315@nixpkgs.nixlore.dev>
References: <65315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65315#issuecomment-514504435
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also you should switch this expression to use `mkDerivation` which will automatically add wrapQtAppsHook.
> > to nativeBuildInputs without explicitly specifying this
> 
> I don't get that exactly. The package is build with a `mkDerivation` expression (line 24). What am I missing?

Oh - I guess I misunderstood your comment.
