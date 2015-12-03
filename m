From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add coreutils-prefixed to install coreutils as gls, ggrep, etc.
Date: Thu, 03 Dec 2015 19:41:58 +0000
Message-ID: <11421.c161758548@nixpkgs.nixlore.dev>
In-Reply-To: <11421@nixpkgs.nixlore.dev>
References: <11421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11421#issuecomment-161758548
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm adding them to my nix-profile so that they're available globally:

```
jeejah:burke * > nix-env -q | grep coreutils
coreutils-8.24
jeejah:burke * > which gls
/Users/burke/.nix-profile/bin/gls
jeejah:burke * >
```

I guess they replace the BSD coreutils inside the build sandbox or whatever, but this is a different usecase.
