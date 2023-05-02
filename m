From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Tue, 02 May 2023 06:12:47 +0000
Message-ID: <32084.c1530938374@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-1530938374
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch2` still drops the rename part of https://gitlab.gnome.org/GNOME/NetworkManager-fortisslvpn/-/commit/084ef529c5fb816927ca54866f66b340265aa9f6.diff
