From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_weechat-matrix-bridge:_fails_to_load_with_=E2=80=9Cundefine?= =?utf-8?q?d_symbol:_lua=5Fobjlen=E2=80=9D?=
Date: Wed, 21 Aug 2019 18:43:39 +0000
Message-ID: <65271.c523597960@nixpkgs.nixlore.dev>
In-Reply-To: <65271@nixpkgs.nixlore.dev>
References: <65271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65271#issuecomment-523597960
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggestion I meant was to check what upstream says about lua compatibility and perhaps use that version of lua (if that doesn't collide with something else &ndash; I haven't looked).  Or... this function rename should be easy to fix by itself, but there are much worse incompatibilities between the language versions.
