From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.cgi: 4.59 -> 5.02
Date: Thu, 17 Dec 2026 15:18:58 +0000
Message-ID: <588958.c7810671037@nixpkgs.nixlore.dev>
In-Reply-To: <588958@nixpkgs.nixlore.dev>
References: <588958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588958#issuecomment-7810671037
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217151858.-j0JOIpPXUN09oXGTANZiCQ_79XnAPRnuZ_VY2_WrDE@z>

FYI the taint flag bypass bug (CVE-2026-120642) that this fixes is absolutely horrendous and way easier to exploit than any of the PHP memory safety bugs that people freaked out about. @LeSuisse
