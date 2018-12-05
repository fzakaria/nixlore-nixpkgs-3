From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vault: 0.11.5 -> 1.0.0
Date: Wed, 05 Dec 2018 02:05:42 +0000
Message-ID: <51524.c444331097@nixpkgs.nixlore.dev>
In-Reply-To: <51524@nixpkgs.nixlore.dev>
References: <51524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51524#issuecomment-444331097
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg is choking on `aarch64-linux`, though I can't immediately find any recent `aarch64-build` on Hydra. Is this a regression? Maybe we should just restrict vault to x86/Linux, for now?
