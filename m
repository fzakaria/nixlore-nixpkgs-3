From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoscope: 77 -> 85
Date: Mon, 04 Sep 2017 03:01:38 +0000
Message-ID: <28785.c326855838@nixpkgs.nixlore.dev>
In-Reply-To: <28785@nixpkgs.nixlore.dev>
References: <28785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28785#issuecomment-326855838
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I bisected the breakage of the test in `libarchive-c`; it's caused by f9f9749fd2a7b75bea9660a60634965de98bac88, so cc @fpletz.
