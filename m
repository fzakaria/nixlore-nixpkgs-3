From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupdmgr Failed to connect to daemon: Error calling StartServiceByName for org.freedesktop.fwupd:
Date: Mon, 04 Nov 2019 16:02:34 +0000
Message-ID: <72775.c549421947@nixpkgs.nixlore.dev>
In-Reply-To: <72775@nixpkgs.nixlore.dev>
References: <72775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72775#issuecomment-549421947
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> services.dbus.packages

Thank you @jtojnar I was looking for more clear documentation for this and was unable to find any reference to additional entry needed. maybe make sense to update ...../fwupd/default.nix and add some comments on changes requiered to make it work.
