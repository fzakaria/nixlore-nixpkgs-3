From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver.displayManager: lightdm as default
Date: Tue, 09 Feb 2016 20:02:42 +0000
Message-ID: <12690.c182037092@nixpkgs.nixlore.dev>
In-Reply-To: <12690@nixpkgs.nixlore.dev>
References: <12690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12690#issuecomment-182037092
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelmo sddm and lightdm are interchangeable with gnome 3 and plasma workspaces 5 iirc.
NixOS allows you to choose which one you want to use. sddm will likely succeed lightdm as the default as it matures and if a plasma workspaces 5 live cd emerges. I don't think plasma workspaces 5 by default is on the road map at the moment though. There are much bigger changes on the way for the next release which involve a major version bump of gcc.
