From: "PoolloverNathan" <PoolloverNathan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-enable some SysRq-s disabled by pulling in systemd defaults
Date: Fri, 26 Apr 2024 19:18:06 +0000
Message-ID: <83694.c2079988873@nixpkgs.nixlore.dev>
In-Reply-To: <83694@nixpkgs.nixlore.dev>
References: <83694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83694#issuecomment-2079988873
X-GitHub-Login: PoolloverNathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary fix, this can be changed manually in `configuration.nix` by setting `boot.kernel.sysctl."kernel.sysrq"`.
