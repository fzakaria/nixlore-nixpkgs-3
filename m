From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: cache intermediate files
Date: Sun, 19 Jun 2016 10:08:40 +0000
Message-ID: <16336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16336
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would speed up compilation considerably in many cases if intermediate outputs like .hi and .o are put into individual store paths. This would increase granularity of dependency tracking.
This would allow compilation caching between different versions of the same library.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16336
