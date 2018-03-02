From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_cantarell=5Ffonts:_0.0.25_=E2=86=92_0.100?=
Date: Fri, 02 Mar 2018 23:10:55 +0000
Message-ID: <36231.c370082787@nixpkgs.nixlore.dev>
In-Reply-To: <36231@nixpkgs.nixlore.dev>
References: <36231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36231#issuecomment-370082787
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if it should still be a fixed-output derivation. There might be changes in how `org.gnome.cantarell.metainfo.xml` is generated, for example, `gettext` deciding to change the indentation.
