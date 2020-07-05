From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains rider: backend on .Net Core support
Date: Sun, 05 Jul 2020 09:03:24 +0000
Message-ID: <86227.c653860981@nixpkgs.nixlore.dev>
In-Reply-To: <86227@nixpkgs.nixlore.dev>
References: <86227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86227#issuecomment-653860981
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that executing directly with `nix run -f https://github.com/NixOS/nixpkgs/archive/b90dfdab83c196f479c2eb2209031585e7d961fc.tar.gz jetbrains.rider -c rider` does work under NixOS but not if imported using an overlay.

I'm not quite sure why, I will investigate this later today.
