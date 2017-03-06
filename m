From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable darwin build
Date: Mon, 06 Mar 2017 10:09:16 +0000
Message-ID: <23393.c284354253@nixpkgs.nixlore.dev>
In-Reply-To: <23393@nixpkgs.nixlore.dev>
References: <23393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23393#issuecomment-284354253
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed true, it's hardcoded in `coregrind/Makefile.am` and in turn in `coregrind/Makefile.in`. I will produce a patch to `${darwin.xnu}`.
