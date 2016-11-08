From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Backport Plasma 5.8
Date: Tue, 08 Nov 2016 20:53:44 +0000
Message-ID: <20197.c259256401@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197#issuecomment-259256401
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run

```
nixos-rebuild -I nixpkgs=https://api.github.com/repos/ttuegel/Nixpkgs/tarball/34472326545
```

but that does not put that path as the channel for the normal user apparently.
So if this is merged it'll work fine since then kate will use kf 5.26.

So by all means :shipit:
