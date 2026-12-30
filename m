From: "ZappD0S" <ZappD0S@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feynman: init at 0.5.92
Date: Wed, 30 Dec 2026 15:19:29 +0000
Message-ID: <593648.c8225466028@nixpkgs.nixlore.dev>
In-Reply-To: <593648@nixpkgs.nixlore.dev>
References: <593648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593648#issuecomment-8225466028
X-GitHub-Login: ZappD0S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230151929.1a-X0UKLnB-daWMZqFUgLJu7UzZPFYqjRIrv2_XpSGM@z>

I also removed liteparse unused musl prebuild. This drops the `autoPatchelfIgnoreMissingDeps` list.
