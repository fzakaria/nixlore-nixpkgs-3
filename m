From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timedated can't start because of missing /etc/localtime
Date: Sun, 08 Oct 2023 23:35:42 +0000
Message-ID: <67673.c1752192924@nixpkgs.nixlore.dev>
In-Reply-To: <67673@nixpkgs.nixlore.dev>
References: <67673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67673#issuecomment-1752192924
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS 23.05 `services.localtime.enable` seems to be gone, and setting [`services.localtimed.enable = true;`](https://search.nixos.org/options?channel=23.05&show=services.localtimed.enable&from=0&size=50&sort=relevance&type=packages&query=services.localtimed.enable) seems to work, so we can probably just close this.
