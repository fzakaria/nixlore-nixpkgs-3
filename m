From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Empty name in error message
Date: Thu, 07 Feb 2019 15:48:07 +0000
Message-ID: <55382.c461479190@nixpkgs.nixlore.dev>
In-Reply-To: <55382@nixpkgs.nixlore.dev>
References: <55382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55382#issuecomment-461479190
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's no empty name, the name is `-`, `-.mount` to be exact. And that's the root mount point, as you can see in `systemctl --all` or documented in `man systemd.special`
