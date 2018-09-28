From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Use systemd-tmpfiles to manage /etc symlinks
Date: Fri, 28 Sep 2018 11:57:41 +0000
Message-ID: <47453.c425412786@nixpkgs.nixlore.dev>
In-Reply-To: <47453@nixpkgs.nixlore.dev>
References: <47453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47453#issuecomment-425412786
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure it does. It is designed to re-provision systems like `rm -rf /etc && systemctl reboot`.

https://github.com/systemd/systemd/blob/master/src/tmpfiles/tmpfiles.c
