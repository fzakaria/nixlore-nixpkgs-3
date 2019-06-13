From: "digitalsignalperson" <digitalsignalperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kernel config: use PREEMPT_VOLUNTARY
Date: Thu, 13 Jun 2019 13:19:38 +0000
Message-ID: <61162.c501699261@nixpkgs.nixlore.dev>
In-Reply-To: <61162@nixpkgs.nixlore.dev>
References: <61162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61162#issuecomment-501699261
X-GitHub-Login: digitalsignalperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi folks, wondering about that 2d44588 commit added after the merge (use preempt voluntary only for aarch64)
If the zfs problem is isolated to aarch64, can we keep PREEMPT instead of voluntary for better default x86_64 realtime performance?
