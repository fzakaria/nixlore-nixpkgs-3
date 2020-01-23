From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: init at 0.3.1
Date: Thu, 23 Jan 2020 18:17:25 +0000
Message-ID: <76759.c577804636@nixpkgs.nixlore.dev>
In-Reply-To: <76759@nixpkgs.nixlore.dev>
References: <76759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76759#issuecomment-577804636
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like wayfire 0.3.1 requires [wlroots <0.10.0](https://github.com/WayfireWM/wayfire/blob/3b5c6e904a22b55b6a4926317c3e3f00a26e943f/meson.build#L32), so that's a no-go, now that wlroots in nixpkgs master has jumped to 0.10.0.

I'll probably just leave this PR to languish for now.
