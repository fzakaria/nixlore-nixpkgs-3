From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 00:17:46 +0000
Message-ID: <39329.c416083787@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416083787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39329&attempt_id=1b9833c0-adfd-48b8-8607-f150cd825d2b)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.predictableInterfaceNames.predictable1809

Partial log (click to expand)
```
Cannot nix-instantiate `tests.predictableInterfaceNames.predictable1809' because:
error: attribute 'predictableInterfaceNames' in selection path 'tests.predictableInterfaceNames.predictable1809' not found

```
