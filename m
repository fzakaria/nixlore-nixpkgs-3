From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: do not make media location world-readable on restart
Date: Wed, 23 Dec 2026 06:57:14 +0000
Message-ID: <606070.c7983019726@nixpkgs.nixlore.dev>
In-Reply-To: <606070@nixpkgs.nixlore.dev>
References: <606070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606070#issuecomment-7983019726
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I realized that because I had files in there I wrongly set to 644 and noticed they were world readable although I expected the directory boundary to apply.
