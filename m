From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Package Chart-diagrams-1.9 Does Not Build
Date: Wed, 22 May 2019 07:21:39 +0000
Message-ID: <49406.c494684687@nixpkgs.nixlore.dev>
In-Reply-To: <49406@nixpkgs.nixlore.dev>
References: <49406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49406#issuecomment-494684687
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem no longer reproducible on current master for me. @steinitznavican can you confirm and close this issue?

```
$ nix-shell -I nixpkgs="https://github.com/NixOS/nixpkgs/archive/master.tar.gz" -p haskellPackages.Chart-diagrams
```
