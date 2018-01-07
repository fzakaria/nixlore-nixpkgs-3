From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Debian ucode update for CVE-2017-5715 (Spectre)
Date: Sun, 07 Jan 2018 13:49:15 +0000
Message-ID: <33563.r87099847@nixpkgs.nixlore.dev>
In-Reply-To: <33563@nixpkgs.nixlore.dev>
References: <33563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33563#pullrequestreview-87099847
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! I've also refactored the microcode modules so that microcode updates can also applied at runstime instead of reboots with our only method via initrd. Integrating the patched files from Red Hat proved more difficult than anticipated so this approach makes more sense.

I'll merge after integrating with my changes and a few tests.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
