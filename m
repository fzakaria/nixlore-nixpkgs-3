From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal installer: support cloud-init
Date: Tue, 17 Apr 2018 21:54:16 +0000
Message-ID: <39088.c382161667@nixpkgs.nixlore.dev>
In-Reply-To: <39088@nixpkgs.nixlore.dev>
References: <39088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39088#issuecomment-382161667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39088&attempt_id=792ea14f-4dea-43c9-8abe-e9745a7c423c)

The following builds were skipped because they don't evaluate on aarch64-linux: nixos.iso_minimal.x86_64-linux

Partial log (click to expand)
```
Cannot nix-instantiate `nixos.iso_minimal.x86_64-linux' because:
[31;1merror:[0m attribute 'nixos' in selection path 'nixos.iso_minimal.x86_64-linux' not found

```
