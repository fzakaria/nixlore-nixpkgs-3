From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mosquitto: ipv6 and tls cert store fixes
Date: Wed, 12 Sep 2018 12:58:38 +0000
Message-ID: <46572.c420638622@nixpkgs.nixlore.dev>
In-Reply-To: <46572@nixpkgs.nixlore.dev>
References: <46572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46572#issuecomment-420638622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46572&attempt_id=f89579a6-48fa-4ba7-9b16-23c1a2adca31)

Attempted: mosquitto

Partial log (click to expand)
```
these paths will be fetched (3.10 MiB download, 5.40 MiB unpacked):
  /nix/store/1czm3kr700s7834vmlifx7jwwc950w6f-libwebsockets-3.0.0
  /nix/store/xck9ndq8x0qlg94027a626cc1dyx86vn-mosquitto-1.4.15
copying path '/nix/store/1czm3kr700s7834vmlifx7jwwc950w6f-libwebsockets-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xck9ndq8x0qlg94027a626cc1dyx86vn-mosquitto-1.4.15' from 'https://cache.nixos.org'...
/nix/store/xck9ndq8x0qlg94027a626cc1dyx86vn-mosquitto-1.4.15
```
