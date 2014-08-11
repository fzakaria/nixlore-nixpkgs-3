From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove gccApple from nixpkgs
Date: Mon, 11 Aug 2014 16:37:32 +0000
Message-ID: <3543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3543
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I'm doing the right thing in all places, so I'm just opening this for review.  We can't use `gccApple` on Darwin anymore, so it will ease confusion just to remove it entirely.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3543
base-commit: fc6932a63d7a71396f32a55b150ee141a12fbd03
