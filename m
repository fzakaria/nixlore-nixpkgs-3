From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Poezio bump
Date: Wed, 17 Oct 2018 07:29:04 +0000
Message-ID: <48545.c430520348@nixpkgs.nixlore.dev>
In-Reply-To: <48545@nixpkgs.nixlore.dev>
References: <48545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48545#issuecomment-430520348
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also do not use GPG with poesio on my side, but apparently, archlinux uses the main gnupg (no version requirement mentionned: https://aur.archlinux.org/packages/poezio/). I think we can do that on our side.

I did not realized on my first read, but could you also move the declaration of poezio outside of python-packages.nix as well?
