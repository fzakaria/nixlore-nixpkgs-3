From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: move sshfs alias to aliases.nix and use sshfs-fuse
Date: Tue, 22 Dec 2026 19:06:21 +0000
Message-ID: <605965.rc5022469402@nixpkgs.nixlore.dev>
In-Reply-To: <605965.patch.ab1f0b405449@nixpkgs.nixlore.dev>
References: <605965@nixpkgs.nixlore.dev> <605965.patch.ab1f0b405449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605965#discussion_r5022469402
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222190621.ryfR4ITehzD39lQEVhyOmZAYbirt-RvVRtZjwRIRL8I@z>

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2723,6 +2723,7 @@ mapAliases {
>    ssh-ashkpass-fullscreen = throw "'ssh-askpass-fullscreen' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-08-03
>    ssh-openpgpg-auth = throw "'ssh-openpgpg-auth' has been removed as it is no longer maintained."; # Added 2026-10-23
>    sshd-openpgpg-auth = throw "'sshd-openpgpg-auth' has been removed as it is no longer maintained and fails a few tests."; # Added 2026-10-23
> +  sshfs = sshfs-fuse; # added 2017-08-14

Nit: added -> Added.
