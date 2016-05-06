From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: mkdir /run/user/0
Date: Fri, 06 May 2016 16:43:51 +0000
Message-ID: <14759.c217494377@nixpkgs.nixlore.dev>
In-Reply-To: <14759@nixpkgs.nixlore.dev>
References: <14759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14759#issuecomment-217494377
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the feeling that this fix is hiding another issue that I don't understand right now. How hard is it for you to reproduce the bug ? `/run/user/1000` is a tmpfs on my system, probably mounted by systemd.
