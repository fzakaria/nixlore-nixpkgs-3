From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.90.1 -> 2.90.3
Date: Wed, 23 Dec 2026 10:16:08 +0000
Message-ID: <600553.r6477257498@nixpkgs.nixlore.dev>
In-Reply-To: <600553@nixpkgs.nixlore.dev>
References: <600553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600553#pullrequestreview-6477257498
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223101608.HQIElIYy9iYOMkLDHyiP_LRb8qtcbUJW43gJWTp6220@z>

Approved.

- Checked the NEWS file, just bug fixes, none looks problematic
- Got glib to build locally (x86_64-linux) with most packages in my system closure
- confirmed the patch we had is now included in the new release

2.90.3 is now released, we may want to consider just updating to that straight away. The NEWS look unproblematic for us. They mention two CVE fixed, CVE-2026-86469, CVE-2026-140063, which we don't have on our tracker.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
