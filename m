From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between btrfs-progs and dosfstools, prevents nixos-rebuild
Date: Tue, 26 Feb 2019 22:53:19 +0000
Message-ID: <56432.c467648566@nixpkgs.nixlore.dev>
In-Reply-To: <56432@nixpkgs.nixlore.dev>
References: <56432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56432#issuecomment-467648566
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on this. Looks like the output of the completion generation script includes the path of the input file, meaning completions that are actually equivalent collide in buildEnv.
