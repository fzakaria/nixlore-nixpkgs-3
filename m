From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution doesn't work
Date: Fri, 07 Jan 2022 17:54:25 +0000
Message-ID: <12756.c1007609693@nixpkgs.nixlore.dev>
In-Reply-To: <12756@nixpkgs.nixlore.dev>
References: <12756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12756#issuecomment-1007609693
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be fixed for me. Not sure if something changed in nixpkgs or if I enabled some option that did the trick (maybe `services.gnome.{gnome-settings-daemon,evolution-data-server,gnome-keyring}.enable`).

@ben0x539 @jschwartzenberg @sheyll @raboof is this fixed for you?
