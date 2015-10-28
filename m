From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 6.4.0RC6 -> 7.0.1
Date: Wed, 28 Oct 2015 17:04:17 +0000
Message-ID: <9931.c151910980@nixpkgs.nixlore.dev>
In-Reply-To: <9931@nixpkgs.nixlore.dev>
References: <9931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9931#issuecomment-151910980
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> however `subversion` and a `gcc` are missing as run-time dependencies on my system.

Does it work if these dependencies are installed by other means (e.g.,
separate invocations of `nix-env -i`)?

> Unfortunately I wasn't able to call `Grass` geo-algorithms from `QGis`, but that's not a blocking issue.

I don’t really know how to test that…

I’ve updated this PR to enable GRASS support into QGIS: some more
libraries are built. But it does not seem to be enough: nothing related
to GRASS show up in the plug-in menu.

Thanks.
