From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/supybot: switch to python3, enable systemd sandboxing, add option for installing plugins
Date: Mon, 09 Mar 2020 23:22:31 +0000
Message-ID: <79851.c596825506@nixpkgs.nixlore.dev>
In-Reply-To: <79851@nixpkgs.nixlore.dev>
References: <79851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79851#issuecomment-596825506
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed merge conflict & added `mutableConfig`. The user experience is not great when it's `false` though, sending configuration command to the bot appears as if the configuration was saved but it isn't. At least there's a stacktrace in the logs.
