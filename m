From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Tue, 21 Aug 2018 19:49:10 +0000
Message-ID: <44767.c414799272@nixpkgs.nixlore.dev>
In-Reply-To: <44767@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#issuecomment-414799272
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to break windows builds too:

https://hydra.nixos.org/build/79957713/

Error is:

```
sh: gcc: not found
```
