From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Fri, 14 Sep 2018 12:00:24 +0000
Message-ID: <45950.c421336838@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-421336838
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would moving the file to `bin` help? It should most likely go there anyway. Though I doubt it, the `bin` will most likely depend on the `!outputLib` (`out`) anyway.

Maybe move this one to out and add a symlink to it from bin if it is expected in the environment.
