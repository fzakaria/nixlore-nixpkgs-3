From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Fri, 17 Apr 2020 21:13:16 +0000
Message-ID: <85334.rc410472721@nixpkgs.nixlore.dev>
In-Reply-To: <85334.patch.b3f14109a8fa@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev> <85334.patch.b3f14109a8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#discussion_r410472721
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -263,6 +296,6 @@ in stdenv.mkDerivation {
>      license = licenses.lgpl21Plus;
>      platforms = platforms.linux;
>      priority = 10;
> -    maintainers = with maintainers; [ andir eelco flokli mic92 ];

do we want to bump `passthru.interfaceVersion`?

(grr github doesnt allow me to comment on unaffected parts of the diff. so stupid)
