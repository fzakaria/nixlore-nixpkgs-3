From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration.pl: Interact via DBus
Date: Tue, 22 Apr 2014 11:45:10 +0000
Message-ID: <1665.c41030119@nixpkgs.nixlore.dev>
In-Reply-To: <1665@nixpkgs.nixlore.dev>
References: <1665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1665#issuecomment-41030119
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemctl doesn't use dbus at all if you're running as root. Also, it does more than talk to systemd - it also starts systemd-tty-ask-password-agent.
