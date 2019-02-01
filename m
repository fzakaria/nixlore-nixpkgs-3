From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify segfaults because of gdk-pixbuf
Date: Fri, 01 Feb 2019 19:04:48 +0000
Message-ID: <55048.c459832220@nixpkgs.nixlore.dev>
In-Reply-To: <55048@nixpkgs.nixlore.dev>
References: <55048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55048#issuecomment-459832220
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `coredumpctl gdb` and then `bt` (if you have `systemd.coredump.enable` in your `configuration.nix`)
