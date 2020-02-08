From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.installer: Port installer and ZFS test to python
Date: Sat, 08 Feb 2020 14:36:23 +0000
Message-ID: <78670.c583741900@nixpkgs.nixlore.dev>
In-Reply-To: <78670@nixpkgs.nixlore.dev>
References: <78670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78670#issuecomment-583741900
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging from hydra, `simpleUefiSystemdBoot` seems to have been flaky in the perl test driver as well, so merging this in.
