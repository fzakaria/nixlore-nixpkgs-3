From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Thu, 22 Aug 2019 11:21:20 +0000
Message-ID: <67187.c523863102@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-523863102
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We need help to figure out how to build the tiledb documentation. https://github.com/Intel-HLS/TileDB/wiki/Building-TileDB#step-8---build-tiledb and also how to run its gtest for the checkPhase. Anybody know how to do this?
> 
> for the docs:
> 
> ```
> preInstall = ''
>   make doc
> '';
> ```
> 
> for the gtest, no idea

Thanks @jonringer , Just used `check` in place of `doc`. It is triggering test build for tiledb.  Though it is failing for other reasons.
