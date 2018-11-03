From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiling native gcc for AArch64 fails with "unable to emulate HF" error
Date: Sat, 03 Nov 2018 06:05:00 +0000
Message-ID: <35106.c435563644@nixpkgs.nixlore.dev>
In-Reply-To: <35106@nixpkgs.nixlore.dev>
References: <35106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35106#issuecomment-435563644
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 7 builds correctly now (cc-wrapper works), and GCC 6 still fails due to warnings being treated as errors.
