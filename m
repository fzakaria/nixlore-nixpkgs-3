From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: define defaut state dir (/var...) prefix
Date: Sat, 15 Mar 2014 09:30:07 +0000
Message-ID: <1773.c37721495@nixpkgs.nixlore.dev>
In-Reply-To: <1773@nixpkgs.nixlore.dev>
References: <1773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1773#issuecomment-37721495
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just one flag that could not hurt anyone and is used only for services. I tought `services.dataPrefix` by default set to `/var`. I'm just wondering if it's okay to rewrite nixos modules to use it?
