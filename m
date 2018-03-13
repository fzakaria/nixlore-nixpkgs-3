From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Tue, 13 Mar 2018 23:31:52 +0000
Message-ID: <36893.c372854177@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-372854177
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makefiles are not used with meson so the substitution can be dropped. `libgweather` 3.5.0 also removed GConf and intltool: https://github.com/GNOME/libgweather/blob/37d1ea3c5d4abb01f27dea4c5e2c7771eafa3d27/NEWS#L642 and we can probably trim it even more.
