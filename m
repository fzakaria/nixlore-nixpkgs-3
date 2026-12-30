From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.4.7 -> 3.4.18
Date: Wed, 30 Dec 2026 13:19:45 +0000
Message-ID: <609134.c8222186354@nixpkgs.nixlore.dev>
In-Reply-To: <609134@nixpkgs.nixlore.dev>
References: <609134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609134#issuecomment-8222186354
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@attilaolah can you paste the traceback for those two? the rest of test_sse_host_origin_protection.py passed so loopback binding looks fine, just need to see whether it's a status mismatch or an httpx/race error before deciding between fixing or disabling on darwin.
