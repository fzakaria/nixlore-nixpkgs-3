From: "weskerfoot" <weskerfoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops broken in master
Date: Sun, 18 Nov 2018 05:45:23 +0000
Message-ID: <50419.c439669571@nixpkgs.nixlore.dev>
In-Reply-To: <50419@nixpkgs.nixlore.dev>
References: <50419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50419#issuecomment-439669571
X-GitHub-Login: weskerfoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting the same error. I'm relatively new to nix/nixops. I cloned the repo, installed it, and I still get this when I run `nixops deploy -d trivial` (following the tutorial)

```
error: anonymous function at /home/wes/.nix-defexpr/channels/nixpkgs/nixos/lib/testing.nix:1:1 called without required argument 'pkgs', at /nix/store/prki8c8z7zih01q3nzsp3d6wprv8ymai-nixops-1.6/share/nix/nixops/eval-machine-info.nix:9:6
error: evaluation of the deployment specification failed
```

What branch do I need to be on for the fix? How do I verify that I have the latest release?
