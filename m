From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`symlinkJoin`:_=E2=80=9CNo_such_file_or_directory=E2=80=9D_?= =?utf-8?q?error_when_path_contains_spaces?=
Date: Mon, 21 Dec 2026 16:05:20 +0000
Message-ID: <596699.c7918312741@nixpkgs.nixlore.dev>
In-Reply-To: <596699@nixpkgs.nixlore.dev>
References: <596699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596699#issuecomment-7918312741
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth Did you see my previous post? I’m still really interested interested in seeing the code that you used in order to determine that adding `__structuredAttrs = true;` would fix this issue because it sounds like you know more about this stuff than I do, and I’m still not really sure how to make `symlinkJoin` work with paths that contain spaces.
