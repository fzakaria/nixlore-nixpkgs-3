From: "setaphyte" <setaphyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM starts slowly when noto-fonts-cjk is installed
Date: Mon, 01 Feb 2016 04:46:31 +0000
Message-ID: <12648.c177762600@nixpkgs.nixlore.dev>
In-Reply-To: <12648@nixpkgs.nixlore.dev>
References: <12648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12648#issuecomment-177762600
X-GitHub-Login: setaphyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten the font patches working now. Apparently GDM wasn't working properly with my test config because I hadn't enabled GNOME. Once I did that, everything worked fine.
