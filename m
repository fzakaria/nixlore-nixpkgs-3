From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: compose overrides
Date: Sat, 16 Mar 2019 19:16:28 +0000
Message-ID: <57545.c473576468@nixpkgs.nixlore.dev>
In-Reply-To: <57545@nixpkgs.nixlore.dev>
References: <57545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57545#issuecomment-473576468
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if we simply use `.extend` internally instead? As far as I know, it'll always be there, and as long as we don't expose the changed `haskellPackages` to the users, there's no nasty surprise. Does that make sense, or did I forget something here?
