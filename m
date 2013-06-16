From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Sun, 16 Jun 2013 16:34:24 +0000
Message-ID: <490.c19514688@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-19514688
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Subscribing to

```
nix-channel --add http://hydra.nixos.org/jobset/nixpkgs/xorg-test/channel/latest
```

should do the trick. You may want to remove the original nixpkgs channel, though, to avoid mixing up those two package sets.
