From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Sun, 14 Apr 2019 12:37:45 +0000
Message-ID: <21860.c482966093@nixpkgs.nixlore.dev>
In-Reply-To: <21860@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#issuecomment-482966093
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here's what I've done to test again
1. Logged in
Saw the login keyring was unlocked :heavy_check_mark: 
3. Added some secrets to it (gnome-online-account, ssh, etc.)
These should be unlocked when I login
4. Logged out and logged in
Keyring was unlocked and I can see my secrets :sparkle:
