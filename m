From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fwupd:_1.2.10_=E2=86=92_1.3.3?=
Date: Mon, 18 Nov 2019 19:03:58 +0000
Message-ID: <73700.c555161424@nixpkgs.nixlore.dev>
In-Reply-To: <73700@nixpkgs.nixlore.dev>
References: <73700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73700#issuecomment-555161424
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not have `genpeimg` to mark ASLR and DP/NX on EFI binary but it builds without it.
