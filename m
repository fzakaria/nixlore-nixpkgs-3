From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brltty: initrd support; optional bluetooth/python/tcl
Date: Mon, 14 Dec 2026 22:42:58 +0000
Message-ID: <544358.c7716373388@nixpkgs.nixlore.dev>
In-Reply-To: <544358@nixpkgs.nixlore.dev>
References: <544358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544358#issuecomment-7716373388
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No slowdown observed on my end either — with the ALVA 544 Satellite, switch-root was not delayed and the display handed over cleanly to the booted system's BRLTTY. The BRLTTY_QUIET + TimeoutStopSec fix seems to do its job.
