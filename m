From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix bad patch and fix run-time dependency on gcc
Date: Sat, 06 Jul 2019 20:00:50 +0000
Message-ID: <64395.c508950305@nixpkgs.nixlore.dev>
In-Reply-To: <64395@nixpkgs.nixlore.dev>
References: <64395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64395#issuecomment-508950305
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a good idea to add this to avoid similar issues like this in the future.

```nix
  disallowedReferences = [ stdenv.cc ];
```
