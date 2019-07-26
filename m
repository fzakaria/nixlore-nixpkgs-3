From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita 4.2.2 fails to build
Date: Fri, 26 Jul 2019 16:09:32 +0000
Message-ID: <65420.c515511689@nixpkgs.nixlore.dev>
In-Reply-To: <65420@nixpkgs.nixlore.dev>
References: <65420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65420#issuecomment-515511689
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see any specific version pinning in krita, it just refers to the openjpeg package.

The openjpeg version is passed from all-packages.nix: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L18910
