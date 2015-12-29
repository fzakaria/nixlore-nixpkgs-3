From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager[496]: <error> [1450947554.023776] [nm-modem.c:532] ppp_stage3_ip_config_start(): (ttyUSB2): error starting PPP: (1) Could not find "pppd" binary
Date: Tue, 29 Dec 2015 12:49:40 +0000
Message-ID: <11922.c167782495@nixpkgs.nixlore.dev>
In-Reply-To: <11922@nixpkgs.nixlore.dev>
References: <11922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11922#issuecomment-167782495
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which NixOS version are you running? The package sets `--with-pppd=${ppp}/bin/pppd` so this shouldn't happen..
