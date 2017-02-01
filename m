From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus and Xfce
Date: Wed, 01 Feb 2017 11:44:20 +0000
Message-ID: <22302.c276637619@nixpkgs.nixlore.dev>
In-Reply-To: <22302@nixpkgs.nixlore.dev>
References: <22302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22302#issuecomment-276637619
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A grep in `xfce.xfce4session` shows that it uses `dbus-launch`, without any parameters.

EDIT: actually with some but unrelated: `--sh-syntax`, `--exit-with-session`.
