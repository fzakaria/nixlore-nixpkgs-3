From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emojis too big in gnome-terminal
Date: Tue, 12 Nov 2019 19:53:46 +0000
Message-ID: <73303.c553086791@nixpkgs.nixlore.dev>
In-Reply-To: <73303@nixpkgs.nixlore.dev>
References: <73303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73303#issuecomment-553086791
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @worldofpeace 

I removed this line and I can confirm, that this fixes the problem.

(I added this setting on 2019-09-15 to fix a problem I had with terminal fonts after switching the channel to nixos-19.09. But the problems I had in September don't exist anymore even with this setting removed. So I agree, that its better to disable fontconfig-ultimate.)
