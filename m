From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/powerdns: Use upstream systemd service file
Date: Fri, 29 Nov 2019 12:18:32 +0000
Message-ID: <74525.c559772218@nixpkgs.nixlore.dev>
In-Reply-To: <74525@nixpkgs.nixlore.dev>
References: <74525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74525#issuecomment-559772218
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just add set `ExecStart` in the NixOS module and it will override this option in the provided unit file as well.
