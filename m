From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cheesecutter: init at unstable-2019-12-06
Date: Thu, 19 Mar 2020 19:43:48 +0000
Message-ID: <82666.rc395277216@nixpkgs.nixlore.dev>
In-Reply-To: <82666.patch.baf747b2340d@nixpkgs.nixlore.dev>
References: <82666@nixpkgs.nixlore.dev> <82666.patch.baf747b2340d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82666#discussion_r395277216
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cheesecutter/default.nix b/pkgs/applications/audio/cheesecutter/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, lib, fetchFromGitHub, fetchpatch
> +, acme, ldc, makeWrapper

```suggestion
, acme, ldc, patchelf
```
