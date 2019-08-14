From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-enter: add --silent to suppress activation script output
Date: Wed, 14 Aug 2019 10:55:19 +0000
Message-ID: <66588.rc313815947@nixpkgs.nixlore.dev>
In-Reply-To: <66588.patch.415993d6b71b@nixpkgs.nixlore.dev>
References: <66588@nixpkgs.nixlore.dev> <66588.patch.415993d6b71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66588#discussion_r313815947
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
> @@ -51,11 +55,20 @@ if [[ ! -e $mountPoint/etc/NIXOS ]]; then
>      exit 126

We should probably silent this echo as well.
