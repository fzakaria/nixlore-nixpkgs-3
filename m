From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libvpx: fix loongarch64-linux build
Date: Mon, 14 Dec 2026 20:43:26 +0000
Message-ID: <601759.r6339228157@nixpkgs.nixlore.dev>
In-Reply-To: <601759@nixpkgs.nixlore.dev>
References: <601759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601759#pullrequestreview-6339228157
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, make sense.
Looking through the file again `(if isDarwin || isCygwin then "--enable-static --disable-shared" else "--enable-shared")` probably needs fixing (splitting) as well. Could you add it to this PR or should I make a followup?

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
