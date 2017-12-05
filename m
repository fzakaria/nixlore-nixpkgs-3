From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Tue, 05 Dec 2017 13:10:52 +0000
Message-ID: <27688.c349299684@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-349299684
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Michele Guerini Rocco <notifications@github.com> writes:

> I started working on
> 1. renaming ip{4,6} -> ipv{4,6}.addresses
> 2. renaming ipv{4,6}Routes -> ipv{4,6}.routes
> 3. removing ip{Address,prefixLength}

Please look at #11529. It did that and more years ago. SLNOS now
maintains those patches, so I can cherry-pick them from SLNOS master to
the current master if you're interested.
