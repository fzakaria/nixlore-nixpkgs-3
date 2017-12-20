From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-update-activation-environment is broken
Date: Wed, 20 Dec 2017 12:45:19 +0000
Message-ID: <17943.c353053906@nixpkgs.nixlore.dev>
In-Reply-To: <17943@nixpkgs.nixlore.dev>
References: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-353053906
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

` services.gnome3.gnome-terminal-server.enable = true; services.dbus.packages = [ pkgs.gnome3.gnome_terminal ];services.dbus.socketActivated = true;` works on NixOS.
