From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM xsessions doesn't work?
Date: Sat, 29 Apr 2017 15:38:04 +0000
Message-ID: <23848.c298176216@nixpkgs.nixlore.dev>
In-Reply-To: <23848@nixpkgs.nixlore.dev>
References: <23848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23848#issuecomment-298176216
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix should soon be backported to `17.03`.

Workaround: `services.xserver.desktopManager.default = "none"` (should "disable" xterm).
