From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add libchewing, ibus-chewing and ibus module.
Date: Sun, 23 Feb 2014 14:26:08 +0000
Message-ID: <1713.c35832738@nixpkgs.nixlore.dev>
In-Reply-To: <1713@nixpkgs.nixlore.dev>
References: <1713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1713#issuecomment-35832738
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ibus-daemon` run failed.
Can not execute default config program

If I run `ibus-setup`, it also fails.
*\* (main.py:1633): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Fontconfig warning: "/nix/store/39ji9v080jyjr2q6c1yjcj551nxfydgb-fontconfig-2.10.2/etc/fonts/conf.d/50-user.conf", line 9: reading configurations from ~/.fonts.conf is deprecated.
Can not execute default config program

(main.py:1633): IBUS-WARNING **: Unable to connect to ibus: Could not connect: Connection refused
