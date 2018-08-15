From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Specified group 'render' unknown
Date: Wed, 15 Aug 2018 17:09:40 +0000
Message-ID: <45071.c413266466@nixpkgs.nixlore.dev>
In-Reply-To: <45071@nixpkgs.nixlore.dev>
References: <45071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45071#issuecomment-413266466
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/run/current-system/systemd/lib/udev/rules.d/50-udev-default.rules` contains the offending configurations.

What would be a reasonable thing to do? Create those groups or change the default udev rules?
