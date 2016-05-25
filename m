From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_output_path_=E2=80=98/nix/store/xyz...=E2=80=99_has_r:sha25?= =?utf-8?q?6_hash_X_when_Y_was_expected?=
Date: Wed, 25 May 2016 02:36:06 +0000
Message-ID: <15675.c221458233@nixpkgs.nixlore.dev>
In-Reply-To: <15675@nixpkgs.nixlore.dev>
References: <15675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15675#issuecomment-221458233
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found the problem: commit 64a072e3576daae794712d898efe0fa0f44075a0 has likely caused hashes to change. I'll push a fix for `linear`. This would actually likely change hash of _many_ sources.
