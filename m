From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: 5.1.0 -> 5.2.0
Date: Sat, 13 Apr 2019 18:31:08 +0000
Message-ID: <59031.c482859858@nixpkgs.nixlore.dev>
In-Reply-To: <59031@nixpkgs.nixlore.dev>
References: <59031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59031#issuecomment-482859858
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to fix, as a workaround I personally just disabled use of jemalloc in mysql, but that may not be suitable for general use.  Might be worth checking again soon, presumably upstream has a fix or solution one way or the other :).
