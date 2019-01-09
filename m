From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [linux-hardened] RANDSTRUCT can't be enabled, issues with out of tree modules
Date: Wed, 09 Jan 2019 13:15:39 +0000
Message-ID: <53592.c452692444@nixpkgs.nixlore.dev>
In-Reply-To: <53592@nixpkgs.nixlore.dev>
References: <53592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53592#issuecomment-452692444
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The seed could be (deterministically) derived from the store path of the kernel source (or some other kernel related derivation). This fulfills reproducibility and some amount of diversity.
