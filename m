From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sun, 26 Mar 2017 06:30:15 +0000
Message-ID: <24172.c289261635@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-289261635
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm having the issue with the Nvidia proprietary driver, so as far as I'm aware there is no Wayland involved. LightDM/Slim works fine. GDM doesn't start at all, it gets stuck in a systemd restart loop.

Doubt it's a false positive.
