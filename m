From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kernel config: use PREEMPT_VOLUNTARY
Date: Fri, 14 Jun 2019 15:07:12 +0000
Message-ID: <61162.c502145490@nixpkgs.nixlore.dev>
In-Reply-To: <61162@nixpkgs.nixlore.dev>
References: <61162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61162#issuecomment-502145490
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@digitalsignalperson yes, that is correct, _however_ this was already the case before 1d37727, the only change being that it's now defined explicitly rather than coming from the kernel defconfig.
