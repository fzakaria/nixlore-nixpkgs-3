From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.decompress:_0.6_=E2=86=920.9.0;_o?= =?utf-8?q?camlPackages.git:_1.11.5_=E2=86=92_2.1.0?=
Date: Tue, 22 Oct 2019 06:33:22 +0000
Message-ID: <71501.c544824478@nixpkgs.nixlore.dev>
In-Reply-To: <71501@nixpkgs.nixlore.dev>
References: <71501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71501#issuecomment-544824478
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The “decompress” library needs “checkseum.c”, which is not (yet) available in nixpkgs for AArch64. Marking as broken; to be fixed later.
