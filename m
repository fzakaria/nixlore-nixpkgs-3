From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] flexget: 1.2.337 -> 2.8.17
Date: Sat, 11 Feb 2017 10:07:23 +0000
Message-ID: <21636.c279134254@nixpkgs.nixlore.dev>
In-Reply-To: <21636@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636#issuecomment-279134254
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce that build failure for apscheduler- it succeeds for me both on NixOS and a fresh Ubuntu virtual machine with Nix, though setuptools_scm is clearly declared as a setup dependency so it's not clear to me why it's succeeding here.

In any case, I added setuptools_scm as a dependency which should fix that- it (still) builds for me.
