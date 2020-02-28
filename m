From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: fix double-shebang issue on macOS
Date: Fri, 28 Feb 2020 16:35:34 +0000
Message-ID: <74942.c592593114@nixpkgs.nixlore.dev>
In-Reply-To: <74942@nixpkgs.nixlore.dev>
References: <74942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74942#issuecomment-592593114
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ this is what is blocking the nixpkgs-20.03-darwin channel: [`darwin-tested`](https://hydra.nixos.org/job/nixpkgs/nixpkgs-20.03-darwin/darwin-tested#tabs-constituents) -> `gimp` -> `shared-mime-info`.  /cc @NixOS/nixos-release-managers.
