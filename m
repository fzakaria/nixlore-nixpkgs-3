From: "alistairbill" <alistairbill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim framework does not recognize "knownPlugins" anymore?
Date: Sat, 25 Mar 2017 20:35:28 +0000
Message-ID: <24328.c289237862@nixpkgs.nixlore.dev>
In-Reply-To: <24328@nixpkgs.nixlore.dev>
References: <24328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24328#issuecomment-289237862
X-GitHub-Login: alistairbill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/NixOS/nixpkgs/blob/dcab4279083a4c04c5d64d40eda3a98e903085b9/pkgs/misc/vim-plugins/vim-utils.nix#L415) is the line which causes the issue, as noted by @pikajude on https://github.com/NixOS/nixpkgs/commit/dcab4279083a4c04c5d64d40eda3a98e903085b9
