From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add configuration params for oh-my-zsh
Date: Sun, 23 Apr 2017 11:10:56 +0000
Message-ID: <25140.c296435784@nixpkgs.nixlore.dev>
In-Reply-To: <25140@nixpkgs.nixlore.dev>
References: <25140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25140#issuecomment-296435784
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to have a dedicated module and an own scope for oh my zsh (so `zsh.ohMyZshEnable` would become `zsh.oh-my-zsh.enable`).
