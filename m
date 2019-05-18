From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: 1.28.0 -> 1.30.0
Date: Sat, 18 May 2019 16:49:18 +0000
Message-ID: <61644.c493690837@nixpkgs.nixlore.dev>
In-Reply-To: <61644@nixpkgs.nixlore.dev>
References: <61644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61644#issuecomment-493690837
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on NixOS and it seems to work fine. It also seems to have fixed the bug where XDG_RUNTIME_DIR wasn't being set which started happening on a recent nixos-unstable release.
