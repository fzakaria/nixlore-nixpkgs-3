From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broken darwin packages (c)
Date: Thu, 13 Sep 2018 21:23:08 +0000
Message-ID: <46628.c421157744@nixpkgs.nixlore.dev>
In-Reply-To: <46628@nixpkgs.nixlore.dev>
References: <46628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46628#issuecomment-421157744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46628&attempt_id=4aac3033-bf33-44f1-976f-5ca18ff09f9f)

Attempted: cargo-web, cernlib, csfml

Partial log (click to expand)
```
these paths will be fetched (12.79 MiB download, 74.23 MiB unpacked):
  /nix/store/2ih219zfacqp833bfa9brr8xnhs4n3p5-cernlib-2006
  /nix/store/a9h9ddyjc0bhlaim7xpkqb72y41431kl-cargo-web-0.6.15
  /nix/store/dmsm72jfywdkk95041z50s0pfq1d8na7-csfml-2.4
copying path '/nix/store/a9h9ddyjc0bhlaim7xpkqb72y41431kl-cargo-web-0.6.15' from 'https://cache.nixos.org'...
copying path '/nix/store/2ih219zfacqp833bfa9brr8xnhs4n3p5-cernlib-2006' from 'https://cache.nixos.org'...
copying path '/nix/store/dmsm72jfywdkk95041z50s0pfq1d8na7-csfml-2.4' from 'https://cache.nixos.org'...
/nix/store/a9h9ddyjc0bhlaim7xpkqb72y41431kl-cargo-web-0.6.15
/nix/store/2ih219zfacqp833bfa9brr8xnhs4n3p5-cernlib-2006
/nix/store/dmsm72jfywdkk95041z50s0pfq1d8na7-csfml-2.4
```
