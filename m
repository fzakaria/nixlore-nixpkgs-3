From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] nixos-version: Add lsb_release compatibility
Date: Sun, 26 Feb 2017 01:08:43 +0000
Message-ID: <23175.rc103092776@nixpkgs.nixlore.dev>
In-Reply-To: <23175.patch.f12018c0a660@nixpkgs.nixlore.dev>
References: <23175@nixpkgs.nixlore.dev> <23175.patch.f12018c0a660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23175#discussion_r103092776
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
> @@ -115,16 +115,14 @@ if [[ "$all" = "1" ]] || [[ "$revision" = "1" ]]; then
>    fi
>    # TODO: echo "@nixosRevision@"?
>    # Revision comes from: VERSION="16.09.git.effc189 (Flounder)" -> effc189

you should also update the comment
