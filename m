From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix bracketed-paste-magic
Date: Tue, 11 Feb 2020 18:42:24 +0000
Message-ID: <78819.r356900532@nixpkgs.nixlore.dev>
In-Reply-To: <78819@nixpkgs.nixlore.dev>
References: <78819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78819#pullrequestreview-356900532
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Disclaimer: I just happened to observe this as well, but I'm not experienced enough with zsh to give technical feedback).

I managed to reproduce this (ocassionally, but with no actual pattern) with alacritty 0..4.1 (on nixos 19.09), but not with kitty (used the versions 0.15.2 and 0.16.0). Also, when using this fix, I can't copy anything anymore.
