From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: enable on 32bit x86
Date: Mon, 30 Jul 2018 12:45:55 +0000
Message-ID: <44229.c408850727@nixpkgs.nixlore.dev>
In-Reply-To: <44229@nixpkgs.nixlore.dev>
References: <44229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44229#issuecomment-408850727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44229&attempt_id=038f264f-adec-45a5-a58c-c62a459ff2dd)

Attempted: rr

Partial log (click to expand)
```
these paths will be fetched (2.08 MiB download, 9.50 MiB unpacked):
  /nix/store/fdzlxsclph1sd3br09k23qykcbcfvbw8-capnproto-0.6.1
  /nix/store/mpl75386g01zh338yh94fai0xmwg7qij-rr-5.2.0
copying path '/nix/store/fdzlxsclph1sd3br09k23qykcbcfvbw8-capnproto-0.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/mpl75386g01zh338yh94fai0xmwg7qij-rr-5.2.0' from 'https://cache.nixos.org'...
/nix/store/mpl75386g01zh338yh94fai0xmwg7qij-rr-5.2.0
```
