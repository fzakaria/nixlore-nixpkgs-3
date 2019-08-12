From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packages for the python coreapi client
Date: Mon, 12 Aug 2019 17:41:33 +0000
Message-ID: <66391.c520523263@nixpkgs.nixlore.dev>
In-Reply-To: <66391@nixpkgs.nixlore.dev>
References: <66391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66391#issuecomment-520523263
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've incorporated your changes, but I'm wondering, what's the purpose of moving the python module to .hidden?

Oh, it's to "prove" that the tests are being run against the _installed_ module, rather than the directory-local source dir.

> It seems to have disappeared after using your way to fetch from Github.

Ah right yeah, sometimes people screw up the pypi packaging of a tarball, quite possible that's what's happened here.
