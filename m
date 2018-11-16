From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: 1.10.0 -> 1.11.0
Date: Fri, 16 Nov 2018 15:08:13 +0000
Message-ID: <50459.c439422101@nixpkgs.nixlore.dev>
In-Reply-To: <50459@nixpkgs.nixlore.dev>
References: <50459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50459#issuecomment-439422101
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you incoperate those? Especially `--sysconfdir=/etc` and the lookup order of plugins is important: https://github.com/Mic92/nixpkgs/commit/d99537c99c6598a0a3e294c441eb1dca975a7e70
