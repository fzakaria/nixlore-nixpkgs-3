From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv no longer builds on darwin due to PR #2798
Date: Tue, 17 Jun 2014 17:17:19 +0000
Message-ID: <2982.c46337397@nixpkgs.nixlore.dev>
In-Reply-To: <2982@nixpkgs.nixlore.dev>
References: <2982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2982#issuecomment-46337397
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's a difficult thing when most people aren't able to test at all, and different people can even get different results. By people trying to rebuild what they use, you always test only quite limited subset, so the value of Hydra testability (coming from purity) is immense for nixpkgs to be well usable.

Besides, those people on modern Macs will IMHO typically follow a channel and get working binaries as usual.
