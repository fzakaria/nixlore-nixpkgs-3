From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: split into versions (major releases)
Date: Thu, 21 Feb 2019 23:26:29 +0000
Message-ID: <56159.r206592836@nixpkgs.nixlore.dev>
In-Reply-To: <56159@nixpkgs.nixlore.dev>
References: <56159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56159#pullrequestreview-206592836
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Although the way you split is technically correct, there's a lot of duplicated code. Please take a look at how it's done for Terraform:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/terraform/default.nix
- https://github.com/NixOS/nixpkgs/blob/a1c295e971c8e417ae2db626c4ceffdfd3265dcd/pkgs/top-level/all-packages.nix#L22836-L22841
