From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Mon, 13 Nov 2023 23:46:25 +0000
Message-ID: <12757.c1809311985@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-1809311985
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not on nixos though

You sure? I just yesterday saw it working exactly as bjornfor described. After `nixos-rebuild swtich`, Gnome immediately picked up the new .desktop files and added them to the menu, just without the right icon. 

Seems to me that this issue is reduced to tracking an upstream bug as per the Apr. 30 comment.
