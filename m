From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: allows to be less strict on modDirVersion
Date: Wed, 30 May 2018 18:32:35 +0000
Message-ID: <41262.c393270015@nixpkgs.nixlore.dev>
In-Reply-To: <41262@nixpkgs.nixlore.dev>
References: <41262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41262#issuecomment-393270015
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it has to match or all those external modules using it in paths (https://github.com/NixOS/nixpkgs/blob/c5a088bf2b1b03081d64c5a2949e79d8f50e357f/pkgs/os-specific/linux/zfs/default.nix#L105) will fail to build.
