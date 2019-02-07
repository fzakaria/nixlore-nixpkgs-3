From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: install completions
Date: Thu, 07 Feb 2019 15:36:55 +0000
Message-ID: <55282.c461473649@nixpkgs.nixlore.dev>
In-Reply-To: <55282@nixpkgs.nixlore.dev>
References: <55282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55282#issuecomment-461473649
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt it. I tested this with `programs.zsh.enable = true` which already links `/share/zsh` which is also why I could run `source /run/current-system/sw/share/zsh/site-functions/_kitty` to get the completions working.
