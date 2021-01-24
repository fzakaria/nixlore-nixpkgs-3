From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sun, 24 Jan 2021 15:11:11 +0000
Message-ID: <59211.c766363588@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#issuecomment-766363588
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vskilet Looks to me syslog integration isn't a showstopper, reading other comments in this thread. NixOS cannot reasonably request all packages to perfectly fit its "best practices". The only remaining concern seems to be @peterhoeg's suggestion of properly using systemd `LogDirectory` directive as a workaround, and maybe my suggestion to reduce log level because it is needlessly verbose (including private data) in debug mode.
