From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kwin segfaults on trunk
Date: Thu, 12 Apr 2018 16:14:52 +0000
Message-ID: <38752.c380861403@nixpkgs.nixlore.dev>
In-Reply-To: <38752@nixpkgs.nixlore.dev>
References: <38752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38752#issuecomment-380861403
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. Booting into a fully nixos-unstable channel OS and running `kwin_x11` just results in an instant segfault (vs. if I let the session log in it seems to segfault at 50% of the desktop restore feature), so for me it didn't do the necessary magic to fix it.
