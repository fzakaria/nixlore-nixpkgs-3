From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] berglas: 0.5.0 -> 0.5.1
Date: Sat, 14 Mar 2020 16:26:07 +0000
Message-ID: <82588.rc392600432@nixpkgs.nixlore.dev>
In-Reply-To: <82588.patch.98aa4da995c2@nixpkgs.nixlore.dev>
References: <82588@nixpkgs.nixlore.dev> <82588.patch.98aa4da995c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82588#discussion_r392600432
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/berglas/default.nix b/pkgs/tools/admin/berglas/default.nix
> @@ -3,20 +3,20 @@
>  buildGoModule rec {
>  
>    name = "berglas-${version}";

```suggestion
  pname = "berglas";
```
