From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal installer: support cloud-init
Date: Tue, 17 Apr 2018 21:55:22 +0000
Message-ID: <39088.c382161970@nixpkgs.nixlore.dev>
In-Reply-To: <39088@nixpkgs.nixlore.dev>
References: <39088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39088#issuecomment-382161970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39088&attempt_id=83ae01ad-ee1f-4f36-a6d6-9928ec8cf5e4)

The following builds were skipped because they don't evaluate on aarch64-linux: iso_minimal.x86_64-linux

Partial log (click to expand)
```
Cannot nix-instantiate `iso_minimal.x86_64-linux' because:
[31;1merror:[0m attribute 'iso_minimal' in selection path 'iso_minimal.x86_64-linux' not found

```
