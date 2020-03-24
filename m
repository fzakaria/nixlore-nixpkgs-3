From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix service so it works with mysql80 package [20.03 backport]
Date: Tue, 24 Mar 2020 00:46:19 +0000
Message-ID: <83254.c602937703@nixpkgs.nixlore.dev>
In-Reply-To: <83254@nixpkgs.nixlore.dev>
References: <83254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83254#issuecomment-602937703
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @NixOS/nixos-release-managers - currently `services.mysql` is broken if you specify `services.mysql.package = pkgs.mysql80;`, and minimal non breaking changes to the module can correct this.
