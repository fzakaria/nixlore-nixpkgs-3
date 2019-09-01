From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Sun, 01 Sep 2019 21:57:38 +0000
Message-ID: <66859.c526956434@nixpkgs.nixlore.dev>
In-Reply-To: <66859@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#issuecomment-526956434
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For GNOME, I regularly check [my packages](https://repology.org/projects/?maintainer=jtojnar%40gmail.com&outdated=1&inrepo=nix_unstable) and flag anything that is unstable. Usually, I catch them pretty soon after they appear in Fedora Rawhide, preventing nixpkgs-update from picking them up. After two release cycles, almost every package related to GNOME platform has an ignore pattern on Repology, so only few infrequently released packages remain to be flagged in the future. I guess something similar will need to be done for Xfce.
