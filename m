From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to subscribe to security advisory notices for nixpkgs / nixos?
Date: Thu, 20 Oct 2016 02:29:52 +0000
Message-ID: <13515.c254993182@nixpkgs.nixlore.dev>
In-Reply-To: <13515@nixpkgs.nixlore.dev>
References: <13515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13515#issuecomment-254993182
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Fixes from October 19 (https://github.com/NixOS/nixpkgs/issues/19678), to be released to 16.09 and unstable once hydra builds:
- #19679 mpg123: 1.22.2 -> 1.23.8 for CVE-2016-1000247
- #19614 guile: 2.0.12 -> 2.0.13 (for CVE)
- #19681 ghostscript: 9.18 -> 9.20 for multiple CVEs
- #19682 dbus: 1.10.10 -> 1.10.12 for CVE-2015-0245
- #19683 ffmpeg: 3.1.3 -> 3.1.4
- #19685 nsd: 4.1.12 -> 4.1.13 for CVE-2016-6173
- #19687 quagga: 1.0.20160315 -> 1.0.20161017 for CVE-2016-1245
- #19702 tracker: 1.8.0 -> 1.10.1 (16.09)
- #19707 oraclejdk: 8u101/102 -> 8u111/112
- #19708 mysql: 5.5.52 -> 5.5.53
- #19709 mysql: 5.7.15 -> 5.7.16
- #19710 libtiff: patch for many CVEs
- pythonPackages.suds: mark as broken in 58e46e2 / 7145fec.

On master only, upgrading KDE: https://github.com/NixOS/nixpkgs/commit/9cd8b4e2d7846d897787963d5a2e11d3c12f30e1 but a proposed upgrade for KDE in 16.09: https://github.com/NixOS/nixpkgs/pull/19706

Chromium has an outstanding issue (https://lwn.net/Vulnerabilities/703767/) without any solution yet.

Note, if you'd like to help on the next week's hunt please add a comment to issue https://github.com/NixOS/nixpkgs/issues/19678 :)
