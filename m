From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Mon, 17 Sep 2018 21:36:45 +0000
Message-ID: <46152.c422180112@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-422180112
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  LGTM. Could you see if upstream might accept the patch?

You're right. This patch isn't nixos-specific anymore. I'll consider filing it upstream when we have agreed on a solution on how to iterate over `XDG_DATA_DIRS` properly.
