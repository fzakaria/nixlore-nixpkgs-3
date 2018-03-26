From: "brendanhay" <brendanhay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhall-nix install error: missing dependencies
Date: Mon, 26 Mar 2018 08:14:36 +0000
Message-ID: <37753.c376082559@nixpkgs.nixlore.dev>
In-Reply-To: <37753@nixpkgs.nixlore.dev>
References: <37753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37753#issuecomment-376082559
X-GitHub-Login: brendanhay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue installing `stack2nix` with identical system specs as above. Minimal reproduction via:

```
nix-env -iA nixos.haskellPackages.hnix
```

Using the `nixos-unstable` channel:

```
nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```
