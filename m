From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Tue, 08 Sep 2020 07:57:35 +0000
Message-ID: <86225.c688692241@nixpkgs.nixlore.dev>
In-Reply-To: <86225@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#issuecomment-688692241
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixed `mkEnableOption`
- Dropped `extraArgs`
- Switched to `programs.proxychains` instead of `services`
- `attrsOf` instead of `listOf` for `programs.proxychain.proxies`
- Removed option `apply`ies
