From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Fri, 13 Dec 2019 15:21:01 +0000
Message-ID: <53843.c565480115@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-565480115
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that XMonad works when launched from lightdm (`M-C-x` keyboard launches xterm). But unlike on unstable, the background is missing, need to investigate this.

The tests are broken on unstable as well since the Python port as @worldofpeace noted. The Xmobar also does not seem to do anything so I wonder why it is there.
