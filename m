From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup don't work with default settings
Date: Tue, 22 Aug 2017 19:00:11 +0000
Message-ID: <24728.c324120731@nixpkgs.nixlore.dev>
In-Reply-To: <24728@nixpkgs.nixlore.dev>
References: <24728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24728#issuecomment-324120731
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can still get emails as described [here](https://wiki.archlinux.org/index.php/Systemd/Timers#MAILTO). The defaults here are also saner, since no email is send, if the program has any output to stdout,
