From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Tue, 12 Jan 2021 13:35:38 +0000
Message-ID: <83597.rc555773284@nixpkgs.nixlore.dev>
In-Reply-To: <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev> <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#discussion_r555773284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dgedit/default.nix b/pkgs/applications/audio/dgedit/default.nix
> @@ -0,0 +1,34 @@
> +{ lib

```suggestion
{ stdenv
, lib
```

You shouldn't take my suggestions as the truth and always test them because I do not test them.
