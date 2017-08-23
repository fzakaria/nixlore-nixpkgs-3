From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CoreFoundation: use rpath to fix issues when using frameworks
Date: Wed, 23 Aug 2017 19:58:44 +0000
Message-ID: <27598.c324445458@nixpkgs.nixlore.dev>
In-Reply-To: <27598@nixpkgs.nixlore.dev>
References: <27598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27598#issuecomment-324445458
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably merge this to staging soon. You can test it by using my fork, eg.

```
nix-build https://github.com/LnL7/nixpkgs/archive/darwin-cf-rpath.tar.gz -A hello
```
