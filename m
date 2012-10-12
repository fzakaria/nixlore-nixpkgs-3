From: "ecarreras" <ecarreras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fix xfce4 panel plugins
Date: Fri, 12 Oct 2012 18:22:08 +0000
Message-ID: <150.c9385534@nixpkgs.nixlore.dev>
In-Reply-To: <150@nixpkgs.nixlore.dev>
References: <150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150#issuecomment-9385534
X-GitHub-Login: ecarreras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, for now the user profile isn't searched because @edolstra points[1] to this bug in xfce4-panel[2], and seems that xfce doesn't support it from version 4.7.0.

[1] http://article.gmane.org/gmane.linux.distributions.nixos/9670
[2] https://bugzilla.xfce.org/show_bug.cgi?id=5455
