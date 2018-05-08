From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock/i3lock-color: meta: improve description
Date: Tue, 08 May 2018 20:53:13 +0000
Message-ID: <40142.c387538904@nixpkgs.nixlore.dev>
In-Reply-To: <40142@nixpkgs.nixlore.dev>
References: <40142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40142#issuecomment-387538904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40142&attempt_id=46c1bd4d-a6e7-4752-95ba-823de50026f6)

Attempted: i3lock

The following builds were skipped because they don't evaluate on aarch64-linux: i3lock-color

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/8jfwbcjbx45kff7vvb8ivwfv5ipsrkib-i3lock-2.10
copying path '/nix/store/8jfwbcjbx45kff7vvb8ivwfv5ipsrkib-i3lock-2.10' from 'https://cache.nixos.org'...
/nix/store/8jfwbcjbx45kff7vvb8ivwfv5ipsrkib-i3lock-2.10
```
