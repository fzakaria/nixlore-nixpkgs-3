From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package Request] Gradle (auto) completion
Date: Sat, 04 Aug 2018 00:18:19 +0000
Message-ID: <42799.c410406383@nixpkgs.nixlore.dev>
In-Reply-To: <42799@nixpkgs.nixlore.dev>
References: <42799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42799#issuecomment-410406383
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah good to know! I've been testing on NixOS, `configuration.nix` usually which defines the system's entire state. But I'm fairly certain that this is related to `gradle-completion` living in `~/.nix-profile`, please give me som etime to investigate, but this sounds like a bug in the bash packages themselves...
