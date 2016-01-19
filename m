From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 15:42:55 +0000
Message-ID: <12474.c172892327@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172892327
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @copumpkin Again, the implicit claim being made is that the full coreutils functionality is somehow essential to the functioning of NixOS or portable shell scripts — if this behaviour is available, it will be relied on.
Hence I would need to support it for my customers' containers too, since there is no effective commitment to not relying on it on the NixOS side.
