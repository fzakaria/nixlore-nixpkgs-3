From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.signedjson: 1.0.0 -> 1.1.0
Date: Sat, 22 Feb 2020 18:32:57 +0000
Message-ID: <80449.c589985158@nixpkgs.nixlore.dev>
In-Reply-To: <80449@nixpkgs.nixlore.dev>
References: <80449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80449#issuecomment-589985158
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately this breaks matrix-synapse, which is the only consumer:
```
error: build of '/nix/store/sh6yaln159has3rk0x90kmkdn2gjip28-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80449
1 package failed to build:
matrix-synapse

3 package built:
python27Packages.signedjson python37Packages.signedjson python38Packages.signedjson
```
