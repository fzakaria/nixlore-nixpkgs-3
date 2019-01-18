From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib.setupHook: fix gsettings-schemas location
Date: Fri, 18 Jan 2019 03:26:43 +0000
Message-ID: <54130.c455415463@nixpkgs.nixlore.dev>
In-Reply-To: <54130@nixpkgs.nixlore.dev>
References: <54130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54130#issuecomment-455415463
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xflux-gui` is probably the only thing that uses it. Maybe the [arch patch](https://git.archlinux.org/svntogit/community.git/tree/trunk/no-python.patch?h=packages/libappindicator) would help. Though, they did not remove python from `configure.ac` for some reason.

Or maybe we could switch to https://github.com/AyatanaIndicators/libayatana-appindicator like Debian is doing.
