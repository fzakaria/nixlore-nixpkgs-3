From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mates: fix hash
Date: Wed, 13 Jan 2016 19:44:25 +0000
Message-ID: <11926.c171411315@nixpkgs.nixlore.dev>
In-Reply-To: <11926@nixpkgs.nixlore.dev>
References: <11926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11926#issuecomment-171411315
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What causes these hash changes? When I pick this PR atop master, the hashes won't match (again):
`output path ‘/nix/store/b7f82cgqaqv0h61lpn58gm043mkz7js6-mates-0.1.0-fetch’ should have r:sha256 hash ‘0h8i4y7fr57k31s0m4c5dyzwim6y9f01rljvh2kjpnff97fc25xx’, instead has ‘0p899zx0ffn1grzxfgvdfid19mxzbax5ll5wc5xq75594dl81avb’
`
