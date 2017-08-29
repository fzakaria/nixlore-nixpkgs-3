From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hsevm: v0.3.2 -> v0.6.4
Date: Tue, 29 Aug 2017 23:55:17 +0000
Message-ID: <28694.c325837541@nixpkgs.nixlore.dev>
In-Reply-To: <28694@nixpkgs.nixlore.dev>
References: <28694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28694#issuecomment-325837541
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me:
```
configuring hsevm-0.3.2...
Setup: Encountered missing dependencies:
brick >=0.17.2 && <0.18, vty ==5.15.*
builder for ‘/nix/store/7phd9xrzl0zl7r57ssxz25d7mc42ik4a-hsevm-0.3.2.drv’ failed with exit code 1
error: build of ‘/nix/store/7phd9xrzl0zl7r57ssxz25d7mc42ik4a-hsevm-0.3.2.drv’ failed
```
