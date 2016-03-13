From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pelican: Fix hash, disable broken tests
Date: Sun, 13 Mar 2016 13:22:17 +0000
Message-ID: <12983.c195956692@nixpkgs.nixlore.dev>
In-Reply-To: <12983@nixpkgs.nixlore.dev>
References: <12983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12983#issuecomment-195956692
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked with nix version 1.11.2, still there.

Here is how I reproduced it:

```
mkdir reproduce
touch reproduce/décembre
nix-hash reproduce
```

Darwin gives a different hash that NixOS.

Should I close this issue and open up a new one on the Nix repo? After these experiments I assume that the issue sits there.
