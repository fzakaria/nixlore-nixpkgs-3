From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_This_fixes_bug_#10825_for_hexchat._Hexchat_load?= =?utf-8?q?s_enchant_library_at_=E2=80=A6?=
Date: Sat, 02 Jan 2016 16:28:08 +0000
Message-ID: <12082.c168404146@nixpkgs.nixlore.dev>
In-Reply-To: <12082@nixpkgs.nixlore.dev>
References: <12082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12082#issuecomment-168404146
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat i tried doing a patchelf read rpath then patchelf write rpath with enchant and hexchat just segfaults with that .  i fixed it in patchphase like you guys suggested.
