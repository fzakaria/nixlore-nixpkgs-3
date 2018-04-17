From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal installer: support cloud-init
Date: Tue, 17 Apr 2018 21:55:18 +0000
Message-ID: <39088.c382161954@nixpkgs.nixlore.dev>
In-Reply-To: <39088@nixpkgs.nixlore.dev>
References: <39088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39088#issuecomment-382161954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39088&attempt_id=88e9a09f-bcf9-4d05-bba9-c94cc13ae42e)

The following builds were skipped because they don't evaluate on x86_64-linux: iso_minimal.x86_64-linux

Partial log (click to expand)
```
Cannot nix-instantiate `iso_minimal.x86_64-linux' because:
error: attribute 'iso_minimal' in selection path 'iso_minimal.x86_64-linux' not found

```
