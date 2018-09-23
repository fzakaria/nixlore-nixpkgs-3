From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable debug info
Date: Sun, 23 Sep 2018 22:32:15 +0000
Message-ID: <47251.c423852991@nixpkgs.nixlore.dev>
In-Reply-To: <47251@nixpkgs.nixlore.dev>
References: <47251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47251#issuecomment-423852991
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, so does setting `separateDebugInfo = true` automatically break the package on Darwin? Does it always have to be `separateDebugInfo = stdenv.isLinux`?
