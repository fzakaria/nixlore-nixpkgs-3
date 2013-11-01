From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade polkit
Date: Fri, 01 Nov 2013 19:58:20 +0000
Message-ID: <1027.c27596298@nixpkgs.nixlore.dev>
In-Reply-To: <1027@nixpkgs.nixlore.dev>
References: <1027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1027#issuecomment-27596298
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was much more complicated than I expected. Volunteers can test https://github.com/vcunat/nixpkgs/commits/release-13.10 I tried (un)mount/logout/suspend/restart for xfce and KDE. NetworkManager is untested at all, and the default config changed semantics a bit (if it even works, there's a TODO, probably just minor difference).
