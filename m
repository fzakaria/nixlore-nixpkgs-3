From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Thu, 19 Jul 2018 19:52:49 +0000
Message-ID: <43825.c406394275@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406394275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43825&attempt_id=73aa0207-10fd-4552-919d-d25871f1df64)

The following builds were skipped because they don't evaluate on x86_64-linux: haskellPacakages.aeson

Partial log (click to expand)
```
Cannot nix-instantiate `haskellPacakages.aeson' because:
error: attribute 'haskellPacakages' in selection path 'haskellPacakages.aeson' not found

```
