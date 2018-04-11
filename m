From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: 3.1.7 -> 4.1.1
Date: Wed, 11 Apr 2018 14:40:57 +0000
Message-ID: <38768.c380477095@nixpkgs.nixlore.dev>
In-Reply-To: <38768@nixpkgs.nixlore.dev>
References: <38768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38768#issuecomment-380477095
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsingular` fails, apparently there is no make target `libsingular` anymore. Upstream apparently removed every mention of it, https://github.com/Singular/Sources/blob/spielwiese/doc/HOWTO-libsingular now only instructs to `make install` (changed from `install-libsingular` in 4ed886341d5).

So I guess "regular" singular and `libsingular` are merged? I'm not sure what the difference was, do you know?

Edit: apparently nothing in nixpkgs depends on `libsingular` either
