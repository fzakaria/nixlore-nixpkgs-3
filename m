From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poretools: init at 0.6.0
Date: Wed, 16 Aug 2017 19:34:31 +0000
Message-ID: <28320.c322875976@nixpkgs.nixlore.dev>
In-Reply-To: <28320@nixpkgs.nixlore.dev>
References: <28320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28320#issuecomment-322875976
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, this is exactly what I was wondering about. Currently I think the only way to reference it is with python27Packages.poretools, because it's in top-level/python-packages.nix. Is that wrong? If so how should it be? Or, is it just the commit message that's the issue?

Looks to me like this is used only as an application. Therefore, it should be called from `all-packages.nix` and not `python-packages.nix`.
