From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php72: 7.2.29 -> 7.2.31
Date: Sat, 16 May 2020 12:45:40 +0000
Message-ID: <87905.c629640393@nixpkgs.nixlore.dev>
In-Reply-To: <87905@nixpkgs.nixlore.dev>
References: <87905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87905#issuecomment-629640393
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, we get two test failures on `aarch64`.. Wonder if it's us or upstream; either way, we should probably disable the tests for `php72` on `aarch64`.
