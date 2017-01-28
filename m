From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: add service
Date: Sat, 28 Jan 2017 23:54:50 +0000
Message-ID: <22225.r18983509@nixpkgs.nixlore.dev>
In-Reply-To: <22225@nixpkgs.nixlore.dev>
References: <22225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22225#pullrequestreview-18983509
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't know how strict our style enforcement is but there is a lot more whitespace then I am used to seeing. For example opening brace of set on the same line as the last code.

```nix
{ config, lib, pkgs, ... }:
with lib;
let
 ...
in {
```

Looks good to me otherwise though.

Reviewed-by: kevincox <kevincox@users.noreply.github.com>
