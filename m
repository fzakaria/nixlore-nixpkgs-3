From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: inside nix-shell, allow make menuconfig"
Date: Mon, 10 Dec 2018 15:21:26 +0000
Message-ID: <51833.c445853284@nixpkgs.nixlore.dev>
In-Reply-To: <51833@nixpkgs.nixlore.dev>
References: <51833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51833#issuecomment-445853284
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. This is what made the kernel recompile in nix-review (I am using nix-shell there for inspecting the builds).
