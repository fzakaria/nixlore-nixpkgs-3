From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.28.1 -> 2.28.2
Date: Thu, 22 Sep 2016 10:35:14 +0000
Message-ID: <18826.c248865994@nixpkgs.nixlore.dev>
In-Reply-To: <18826@nixpkgs.nixlore.dev>
References: <18826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18826#issuecomment-248865994
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if replacing the patch with `substituteInPlace` is an improvement. With `substituteInPlace`, you never know for sure if it's replacing what you want.
