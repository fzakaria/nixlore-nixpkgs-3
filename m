From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvfs/gio modules, e.g. in Xfce + LibreOffice
Date: Sat, 05 Apr 2014 22:05:10 +0000
Message-ID: <1357.c39652146@nixpkgs.nixlore.dev>
In-Reply-To: <1357@nixpkgs.nixlore.dev>
References: <1357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1357#issuecomment-39652146
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK. I think in general coordinating runtime dependencies is something that's still a little rough, our concept of "environment" is a bit ad-hoc (and implemented multiple times). Maybe a general solution there will help here (not saying I have any great ideas yet)
