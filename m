From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_output_path_=E2=80=98/nix/store/xyz...=E2=80=99_has_r:sha25?= =?utf-8?q?6_hash_X_when_Y_was_expected?=
Date: Tue, 24 May 2016 20:01:43 +0000
Message-ID: <15675.c221385153@nixpkgs.nixlore.dev>
In-Reply-To: <15675@nixpkgs.nixlore.dev>
References: <15675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15675#issuecomment-221385153
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you use multiple binary caches that don't agree on the hash of that store path?
