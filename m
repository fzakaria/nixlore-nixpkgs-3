From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Browse Network Shares in Thunar
Date: Thu, 31 Aug 2017 19:25:13 +0000
Message-ID: <22064.c326396538@nixpkgs.nixlore.dev>
In-Reply-To: <22064@nixpkgs.nixlore.dev>
References: <22064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22064#issuecomment-326396538
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I would propose to not turn off SMB by default "just because Xfce is supposed to be lightweight", especially with no mention of this in the manual and no instruction how to get it back. Why can other desktops have it by default but not Xfce? What do you think about a configuration option in the xfce module options to enable/disable smb?
