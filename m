From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/maintainer-list.nix: add PGP/GPG fingerprints
Date: Tue, 02 Oct 2018 15:31:24 +0000
Message-ID: <47663.c426319244@nixpkgs.nixlore.dev>
In-Reply-To: <47663@nixpkgs.nixlore.dev>
References: <47663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47663#issuecomment-426319244
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the short ID is considered insecure so we might as well drop it (I think it's still too easy to generate collisions)
