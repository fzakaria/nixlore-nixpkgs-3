From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium.nix test failure
Date: Wed, 25 Nov 2015 06:23:52 +0000
Message-ID: <11208.c159506812@nixpkgs.nixlore.dev>
In-Reply-To: <11208@nixpkgs.nixlore.dev>
References: <11208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11208#issuecomment-159506812
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing to use this issue to learn about Nix:

I suppose that it is common for files to disappear from the internet. Does this usually "break the build" or does the nix/hydra binary cache usually include all such files? (If the latter then would it be a catastrophe to lose the upstream binary cache if that is acting as a backup of external media that NixOS depends on to build?)

Perhaps one of the manuals or papers discusses this topic?
