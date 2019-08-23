From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_gnome-photos:_3.32.0_=E2=86=92_3.32.1?=
Date: Fri, 23 Aug 2019 04:05:28 +0000
Message-ID: <67318.c524164368@nixpkgs.nixlore.dev>
In-Reply-To: <67318@nixpkgs.nixlore.dev>
References: <67318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67318#issuecomment-524164368
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing part was adding `gnome-photos` to `services.dbus.packages` and enabling the accessibility for dogtail to work. Wow, that is hideous – perhaps we should create a package providing `gsettings` wrapped with desktop schemas.
