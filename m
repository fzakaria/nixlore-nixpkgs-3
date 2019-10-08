From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Catalina 10.15 Beta
Date: Tue, 08 Oct 2019 11:50:11 +0000
Message-ID: <63918.c539476893@nixpkgs.nixlore.dev>
In-Reply-To: <63918@nixpkgs.nixlore.dev>
References: <63918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63918#issuecomment-539476893
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

⚠️ The steps above do not work ⚠️ 

From [this comment](https://github.com/NixOS/nix/issues/2925#issuecomment-522482497), we need to avoid symlinking `/nix` because:

> Some builds apparently resolve symlinks, so impure paths end up in build results.

Current instructions are provided toward the bottom of nixos/nix#2925.
