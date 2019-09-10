From: "shatsky" <shatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxray: init at 510
Date: Tue, 10 Sep 2019 20:23:04 +0000
Message-ID: <68440.c530103930@nixpkgs.nixlore.dev>
In-Reply-To: <68440@nixpkgs.nixlore.dev>
References: <68440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68440#issuecomment-530103930
X-GitHub-Login: shatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently game crashes for me disappointed

Builds and runs for me. Maybe you use wrong launch command? Mine is
`env LD_LIBRARY_PATH="${openxray}/lib:$LD_LIBRARY_PATH" ${openxray}/bin/xr_3da -fsltx /path/to/SCOP/install/fsgame.ltx`
Otherwise might be some GPU driver specific upstream issue, I have i915.
