From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/release-combined.nix: fix tested/supportedSystems (master version of #82886)
Date: Sat, 28 Mar 2020 07:16:27 +0000
Message-ID: <83249.c605407274@nixpkgs.nixlore.dev>
In-Reply-To: <83249@nixpkgs.nixlore.dev>
References: <83249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83249#issuecomment-605407274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My assumption was that @edolstra cut the dependency on other platforms _intentionally_ in 2de3caf011, but the commit doesn't explicitly comment on that point (say, some reasons).

As for different `*Systems` arguments, we really only use the default ones AFAIK.  That's for the big platform-shared NixOS channels &ndash; for instance I'm not aware of any -aarch64 channel.
