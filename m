From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: fix cross compilation build failure
Date: Sat, 11 Jan 2020 16:11:22 +0000
Message-ID: <76972.c573330075@nixpkgs.nixlore.dev>
In-Reply-To: <76972@nixpkgs.nixlore.dev>
References: <76972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76972#issuecomment-573330075
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi indeed - so this should `fetchpatch` `https://sourceware.org/git/gitweb.cgi?p=glibc.git;a=patch;h=9c79cec8cd2a6996a73aa83d79b360ffd4bebde6;hp=969c3355069215f1c1cad800a822d0b303fdc1fa` unconditionally.
