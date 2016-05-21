From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stopping display-manager leads to black screen on 15.09
Date: Sat, 21 May 2016 02:25:58 +0000
Message-ID: <9755.c220753707@nixpkgs.nixlore.dev>
In-Reply-To: <9755@nixpkgs.nixlore.dev>
References: <9755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9755#issuecomment-220753707
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a fresh round of testing, and am still seeing the problem on vanilla release-16.03 at 6e0dddf, and also master at 06aae7c plus linux-4.6 and the latest git of xf86-video-intel (25d2c2d).  See comment 13 on the Freedesktop bug.
