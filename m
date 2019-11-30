From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pip: missing setuptools dependency
Date: Sat, 30 Nov 2019 07:54:27 +0000
Message-ID: <74651.c559922664@nixpkgs.nixlore.dev>
In-Reply-To: <74651@nixpkgs.nixlore.dev>
References: <74651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74651#issuecomment-559922664
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pip does not have a setuptools dependency. What you see is *after* downloading when the package gets installed, which nowadays tries to follow PEP 517 which means whatever backend the package needs needs to be provided.
