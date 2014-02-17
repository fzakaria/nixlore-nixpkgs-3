From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: systemd user services
Date: Mon, 17 Feb 2014 22:48:08 +0000
Message-ID: <1689.c35330302@nixpkgs.nixlore.dev>
In-Reply-To: <1689@nixpkgs.nixlore.dev>
References: <1689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1689#issuecomment-35330302
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should have someting like `system.defaultStateDir` option(by default pointing to /var), which would be reused where needed. Then you could use it like `dataDir = "${config.system.defaultStateDir}/db/postgresql"`. Do you see any problems with that and where should i put this option?
