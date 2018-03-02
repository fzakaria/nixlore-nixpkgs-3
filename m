From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pitivi:_0.96_=E2=86=92_0.99?=
Date: Fri, 02 Mar 2018 15:39:35 +0000
Message-ID: <36201.c369956033@nixpkgs.nixlore.dev>
In-Reply-To: <36201@nixpkgs.nixlore.dev>
References: <36201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36201#issuecomment-369956033
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there is a closure contamination: https://gitlab.gnome.org/GNOME/pitivi/blob/0.99.0/meson.build#L26-37
