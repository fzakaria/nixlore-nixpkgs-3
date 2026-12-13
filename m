From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Sun, 13 Dec 2026 15:57:36 +0000
Message-ID: <601905.rc4904920949@nixpkgs.nixlore.dev>
In-Reply-To: <601905.patch.78432c2b8309@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.patch.78432c2b8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4904920949
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213155736.ITicg_W5n-U9hp4pfUHUbCQvZ1bceiAdq41IC57vvNc@z>

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -27,48 +19,26 @@
>    versionCheckHook,
>    nixosTests,
>    installShellFiles,
> -  fuseSupport ? false,

There doesn't seem to be a way to disable FUSE support anymore.

Should this be kept to not break users that set it?
