From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_This_fixes_bug_#10825_for_hexchat._Hexchat_load?= =?utf-8?q?s_enchant_library_at_=E2=80=A6?=
Date: Sat, 02 Jan 2016 22:42:17 +0000
Message-ID: <12082.c168435794@nixpkgs.nixlore.dev>
In-Reply-To: <12082@nixpkgs.nixlore.dev>
References: <12082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12082#issuecomment-168435794
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rpath way might be safer wrt. package updates, but such library-loading code seems unlikely to change often. I somehow feel better when dlopen asks directly for the particular path instead of searching some lists of directories...
