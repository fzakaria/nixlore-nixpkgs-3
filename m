From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Sun, 26 Jul 2015 20:17:54 +0000
Message-ID: <9003.c125035195@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125035195
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the workaround mentioned in the steam issue:
https://wirejungle.wordpress.com/2015/01/09/how-to-fix-broken-steam-linux-client-with-radeon-graphics-driver-workaround/

@geerds You've only deleted the 32bit libs while your machine runs on 64bit. The 64bit libraries seem to reside within ubuntu12_32/steam-runtime/amd64/{installed,usr/lib,lib} (and not within ubuntu12_64 m-) valve…)

They are deleted with the commands mentioned here as well:
https://bbs.archlinux.org/viewtopic.php?pid=1504046#p1504046
