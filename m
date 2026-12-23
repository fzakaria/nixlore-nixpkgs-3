From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datagrip: 2026.3.0.1 -> 2026.3.1
Date: Wed, 23 Dec 2026 21:00:04 +0000
Message-ID: <585980.c8008649687@nixpkgs.nixlore.dev>
In-Reply-To: <585980@nixpkgs.nixlore.dev>
References: <585980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585980#issuecomment-8008649687
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2026.0.3.1 is affected by multiple security vulnerabilities:

- https://nvd.nist.gov/vuln/detail/cve-2026-154229
- https://nvd.nist.gov/vuln/detail/cve-2026-152687
- https://nvd.nist.gov/vuln/detail/cve-2026-152702

This update PR does not update to 2026.3.2 yet so it doesn't even get rid of any of them.
