From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:41:44 +0000
Message-ID: <587965.rc4574708353@nixpkgs.nixlore.dev>
In-Reply-To: <587965.rc4574625633@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.rc4574625633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4574708353
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114164144.UvnrsBYq2Wy2r5wxp9hUals-_iNpSaj30V-6YUJVxn4@z>

> diff --git a/pkgs/os-specific/linux/binfmt-origin/default.nix b/pkgs/os-specific/linux/binfmt-origin/default.nix

From what I remember, there was interest by Bazel / Buck2 folks, and I know the GNOME OS team was also willing to take a look at it with respect to toolpak. I'm not sure how any of those projects could make issues, share their requirements, contribute packaging scripts, etc. if the implementation is inside nixpkgs.
