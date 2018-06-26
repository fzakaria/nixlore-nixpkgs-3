From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Init at 1.8.0 (was: openafs: 1.6.22.3 -> 1.8.0)
Date: Tue, 26 Jun 2018 16:08:16 +0000
Message-ID: <41889.c400369253@nixpkgs.nixlore.dev>
In-Reply-To: <41889@nixpkgs.nixlore.dev>
References: <41889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41889#issuecomment-400369253
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the direction of this PR. The packages openafs and openafs_1_8 are both maintained for a while to allow for a smooth transition (especially for servers) from OpenAFS 1.6 to 1.8.

I introduced nixos options for package selection to further smoothen the transition.
