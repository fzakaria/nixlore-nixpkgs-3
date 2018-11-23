From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd timeout arguments to use infinity instead of 0
Date: Fri, 23 Nov 2018 10:36:55 +0000
Message-ID: <50934.c441206508@nixpkgs.nixlore.dev>
In-Reply-To: <50934@nixpkgs.nixlore.dev>
References: <50934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50934#issuecomment-441206508
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, nice catch.

While we're at it, it should also be fixed for:
* _TimeoutStopSec_ : in module `google-compute-image`
* _TimeoutSec_ : in modules `cloud-init` and `apcupsd`
