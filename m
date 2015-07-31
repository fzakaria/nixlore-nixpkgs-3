From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts.fonts requires a reboot
Date: Fri, 31 Jul 2015 15:21:37 +0000
Message-ID: <9027.c126723570@nixpkgs.nixlore.dev>
In-Reply-To: <9027@nixpkgs.nixlore.dev>
References: <9027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9027#issuecomment-126723570
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst: there may be other things changed than just attributes (e.g. implementation, versions of dependencies, anything). Note that restarting display-manager would kill _all_ graphical programs and force you to re-log, which is why we don't do it by default.
