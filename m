From: "kevin-hanselman" <kevin-hanselman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: ipfs check not working
Date: Sun, 26 Nov 2017 07:13:20 +0000
Message-ID: <32059.c346989424@nixpkgs.nixlore.dev>
In-Reply-To: <32059@nixpkgs.nixlore.dev>
References: <32059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32059#issuecomment-346989424
X-GitHub-Login: kevin-hanselman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I similarly cannot get the Python plugin `smartd_log` to work. I added python to my configuration.nix, and I can start the Python plugin manually without errors, but when netdata starts the `python.d.plugin` it errors out, saying Python is not available. @davidak did you check `/var/log/netdata/error.log`?
