From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "libmsgpack_1_4: remove"
Date: Sat, 28 Jan 2017 11:38:30 +0000
Message-ID: <22226.c275843314@nixpkgs.nixlore.dev>
In-Reply-To: <22226@nixpkgs.nixlore.dev>
References: <22226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22226#issuecomment-275843314
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neovim-qt is the remaining consumer of 1.4; it builds and appears to run with msgpack 2 here. @7c6f434c might know more about why neovim-qt was configured to build against 1.4.
