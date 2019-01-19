From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Sat, 19 Jan 2019 13:58:54 +0000
Message-ID: <21860.c455782418@nixpkgs.nixlore.dev>
In-Reply-To: <21860@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#issuecomment-455782418
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm slowly studying how PAM works, but it's unrealistic for me to just learn this so i can review the pr properly.

And I'm thinking having this couldn't possibly be much worse that what's already going on :smile: 
If I can check if they're aren't any holes in the implementation this should be fine to have.

I'd like to also open a pr for lightdm as gnome-keyring is broken there also.

If you disagree then we should move towards having #17044
