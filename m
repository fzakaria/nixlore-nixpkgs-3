From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sun, 21 Oct 2018 21:17:40 +0000
Message-ID: <46020.c431704791@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431704791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution was actually quite simple: just clear the whole old rpath before fixing it. I am still not certain why did the package get into the rpath in the first place, though.
