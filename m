From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: use $NIX_BUILD_CORES for each of the crates
Date: Thu, 28 Mar 2019 17:29:09 +0000
Message-ID: <57936.c477695581@nixpkgs.nixlore.dev>
In-Reply-To: <57936@nixpkgs.nixlore.dev>
References: <57936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57936#issuecomment-477695581
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never seen any problem related to this, I think it's fine. So, let's say I have 5 cores, what setting should I choose if I want to keep my cores as busy as possible, but not oversubscribe?
