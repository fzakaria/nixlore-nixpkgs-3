From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 13:26:24 +0000
Message-ID: <594575.rc5066500341@nixpkgs.nixlore.dev>
In-Reply-To: <594575.rc5066254766@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.rc5066254766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066500341
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -690,6 +690,10 @@ in
>          serviceConfig.ExecSearchPath = lib.makeBinPath [ cfg.package.kmod ];
>        };

See my other comment.
