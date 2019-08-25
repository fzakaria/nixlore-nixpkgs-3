From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_weechat-matrix-bridge:_fails_to_load_with_=E2=80=9Cundefine?= =?utf-8?q?d_symbol:_lua=5Fobjlen=E2=80=9D?=
Date: Sun, 25 Aug 2019 05:41:31 +0000
Message-ID: <65271.c524602309@nixpkgs.nixlore.dev>
In-Reply-To: <65271@nixpkgs.nixlore.dev>
References: <65271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65271#issuecomment-524602309
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, can you re-test after #67382?  I see it was using luaffi linked against lua-5.1 and the rest linked against lua-5.2.
