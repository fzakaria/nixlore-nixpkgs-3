From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix evaluation problems
Date: Wed, 03 Oct 2018 04:36:09 +0000
Message-ID: <47700.c426508987@nixpkgs.nixlore.dev>
In-Reply-To: <47700@nixpkgs.nixlore.dev>
References: <47700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47700#issuecomment-426508987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47700&attempt_id=bc7e57bf-4ee0-464f-9a44-ad1f36e200cc)

Attempted: terraform-provider-ibm

The following builds were skipped because they don't evaluate on x86_64-darwin: flpsed, roccat-tools, terraform-provider-libvirt

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (11.32 MiB download, 36.01 MiB unpacked):
  /nix/store/n0qawdlgbjfyyhyq2xjjcrymhix1f2rx-terraform-provider-ibm-0.11.1-bin
copying path '/nix/store/n0qawdlgbjfyyhyq2xjjcrymhix1f2rx-terraform-provider-ibm-0.11.1-bin' from 'https://cache.nixos.org'...
/nix/store/n0qawdlgbjfyyhyq2xjjcrymhix1f2rx-terraform-provider-ibm-0.11.1-bin
```
