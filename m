From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Wed, 13 Feb 2019 15:26:53 +0000
Message-ID: <53672.c463241575@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-463241575
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be affecting the current LTS (4.19.21) in addition to 4.20.8 (as reported by @dtzWill) and 5.0-rc*.

Assuming [the commit tracked down by @aszlig](https://bugzilla.kernel.org/show_bug.cgi?id=202497#c1) is the right one:

 * [4.19.y](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?h=v4.19.21&id=ab5f7407125778bb05274f4a6999c67c4a72d927)
 * [4.20.y](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=c3b081f9e2e3377af8c28336e23efab606268eb3)

Found also in

 * [4.14.y](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=56ade33b1bf76c243cd0da96701b06e2c42d5a45) (v4.14.99)
