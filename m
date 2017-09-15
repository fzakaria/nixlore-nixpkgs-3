From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses apps get displayed incorrectly
Date: Fri, 15 Sep 2017 08:06:14 +0000
Message-ID: <29355.c329712173@nixpkgs.nixlore.dev>
In-Reply-To: <29355@nixpkgs.nixlore.dev>
References: <29355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29355#issuecomment-329712173
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to rebuild `mutt` without that bump in version but as reported in https://github.com/NixOS/nixpkgs/issues/29368 it causes systemd and such things to be rebuild... and I really don't like that! :smile:
