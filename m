From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_output_path_=E2=80=98/nix/store/xyz...=E2=80=99_has_r:sha25?= =?utf-8?q?6_hash_X_when_Y_was_expected?=
Date: Tue, 24 May 2016 22:44:39 +0000
Message-ID: <15675.c221424310@nixpkgs.nixlore.dev>
In-Reply-To: <15675@nixpkgs.nixlore.dev>
References: <15675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15675#issuecomment-221424310
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, strange. Notice that this happens only with `linear`.....
Oh, I noticed now that `linear` is pulled from git. I'm not sure however how would this hash change, too. Do you succe~~ss~~ed building this package?

EDIT: my title was invalid -- this happens with `ghc801`, not with current default GHC.
