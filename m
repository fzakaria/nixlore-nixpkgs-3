From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 11:38:52 +0000
Message-ID: <53843.c564502506@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-564502506
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning I can add a subcommand to `set-session` to only set the defaultSession if there's no history in AccountsService. I then like being able to force a session without history with a `session` option.
Caring whether if it's for autologin doesn't make sense to me, it should just be force without history or initialize with this value.
