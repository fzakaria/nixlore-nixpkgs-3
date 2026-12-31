From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 7.3.0 -> 7.4.0
Date: Thu, 31 Dec 2026 20:16:04 +0000
Message-ID: <609918.r6578395022@nixpkgs.nixlore.dev>
In-Reply-To: <609918@nixpkgs.nixlore.dev>
References: <609918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609918#pullrequestreview-6578395022
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Platform: x86_64-linux
- Build: successful
- Version: iproute2 7.4.0
- Smoke tests: ip -Version, ip -brief address show, ip route show, ss -s
- Limitation: --tests failed during evaluation with max-call-depth exceeded.
