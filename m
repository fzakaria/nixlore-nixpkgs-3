From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree: doesn't work with some display managers
Date: Sun, 05 Jun 2016 08:05:48 +0000
Message-ID: <15988.c223799083@nixpkgs.nixlore.dev>
In-Reply-To: <15988@nixpkgs.nixlore.dev>
References: <15988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15988#issuecomment-223799083
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related, a few months ago, i found that ati_unfree 'worked' with slim+xfce, but the instant i enabled dual-monitor, it segfaulted X and left the gpu in a bad state

attempting to restart X caused the kernel to hang solid

and then upon rebooting, slim worked fine, i logged in, and xfce restored the monitor state, crashing it again!
