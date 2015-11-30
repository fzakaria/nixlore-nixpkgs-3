From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python FFTW bindings.
Date: Mon, 30 Nov 2015 16:22:02 +0000
Message-ID: <11359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11359
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds Python bindings to FFTW. pyFFTW requires floats of size `single`, `double`, and `long-double`. Therefore, I added a `long-double` FFTW. Apparently long-double and SSE2 don't mix well, so I had to update the expression of FFTW

@spwhitt @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11359
base-commit: fc8e28513d316c9becee85e24686b256f93f1cb8
