From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 2.64.0 -> 2.66.0
Date: Tue, 06 Sep 2016 04:50:00 +0000
Message-ID: <18311.c244849114@nixpkgs.nixlore.dev>
In-Reply-To: <18311@nixpkgs.nixlore.dev>
References: <18311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18311#issuecomment-244849114
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @fpletz, we now use `fetchpatch` as requested. I also bumped QT from 5.5 to 5.6 in the process. Seems to work here.

Segfault on exit is still present, but that was always the case it seems.
