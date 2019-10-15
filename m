From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge nixpkgs-channels repo into nixpkgs
Date: Tue, 15 Oct 2019 12:26:33 +0000
Message-ID: <71176.c542186094@nixpkgs.nixlore.dev>
In-Reply-To: <71176@nixpkgs.nixlore.dev>
References: <71176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71176#issuecomment-542186094
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the docs on releasing, the `xx.yy-beta` tag is created at branch-off time: https://nixos.org/nixos/manual/index.html#at-beta-release-time and the `xx.yy` tag is created on the first revision which passes hydra with stableBranch=true, https://nixos.org/nixos/manual/index.html#at-final-release-time
