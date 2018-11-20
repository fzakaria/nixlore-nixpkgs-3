From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: security updates
Date: Tue, 20 Nov 2018 16:31:07 +0000
Message-ID: <50846.r176858841@nixpkgs.nixlore.dev>
In-Reply-To: <50846@nixpkgs.nixlore.dev>
References: <50846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50846#pullrequestreview-176858841
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree. The moderate severity issues are either not applicable (no PA-RISC support) or theoretical. The low severity issues are IMHO not even worth backporting.

Debian is also not backporting and waiting for the next release: https://security-tracker.debian.org/tracker/source-package/openssl

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
