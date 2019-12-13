From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdeApplications: kcalcore dependencies fix
Date: Fri, 13 Dec 2019 16:38:16 +0000
Message-ID: <75533.c565511492@nixpkgs.nixlore.dev>
In-Reply-To: <75533@nixpkgs.nixlore.dev>
References: <75533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75533#issuecomment-565511492
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this fix should block staging next as the only packages failing to build are kitinerary and kdepim-addons which are not used in any other packages
