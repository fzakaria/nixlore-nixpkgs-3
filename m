From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fwupd:_1.2.8_=E2=86=92_1.2.10?=
Date: Sat, 31 Aug 2019 20:00:44 +0000
Message-ID: <67625.c526861302@nixpkgs.nixlore.dev>
In-Reply-To: <67625@nixpkgs.nixlore.dev>
References: <67625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67625#issuecomment-526861302
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superm1 we override it at build time. The pkg-config variable works for finding a path to install polkit actions but, due to the way we install global data, polkit needs to look for it in a different path.
