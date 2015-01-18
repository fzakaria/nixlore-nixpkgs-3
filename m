From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot service doesn't start on reboot
Date: Sun, 18 Jan 2015 20:53:45 +0000
Message-ID: <5830.c70425377@nixpkgs.nixlore.dev>
In-Reply-To: <5830@nixpkgs.nixlore.dev>
References: <5830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5830#issuecomment-70425377
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timeouts are a ugly hack. With systemd you should be able to wait for a specific interface instead using /sys.
