From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaceFM's su, sudo and sudo
Date: Sat, 28 May 2016 06:41:22 +0000
Message-ID: <15758.c222293476@nixpkgs.nixlore.dev>
In-Reply-To: <15758@nixpkgs.nixlore.dev>
References: <15758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15758#issuecomment-222293476
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/IgnorantGuru/spacefm/blob/master/README#L197 this option is still exist. There aro no words that it is obsolete.
What about `spacefm.conf`: there is an option `--sysconfdir`. We just need to set it to `$out/etc` and `sed` the conf file afterwards to set sudo program.

Oh, as I've checked https://github.com/IgnorantGuru/spacefm/blob/master/etc/spacefm.conf, the sudo option is commented there. So how it could override the sudo flag?
