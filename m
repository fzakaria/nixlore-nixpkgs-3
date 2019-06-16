From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running tinc via systemd does not seem to able to use dns
Date: Sun, 16 Jun 2019 19:22:00 +0000
Message-ID: <14433.c502478684@nixpkgs.nixlore.dev>
In-Reply-To: <14433@nixpkgs.nixlore.dev>
References: <14433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14433#issuecomment-502478684
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that even with today's version - 19.03, I need to set `chroot = false;` in order for DNS to work. I wonder if it's an upstream issue but I don't mind it.
