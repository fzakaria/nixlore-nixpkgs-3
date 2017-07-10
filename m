From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.perf fails to build on unstable
Date: Mon, 10 Jul 2017 06:52:22 +0000
Message-ID: <27270.c314020625@nixpkgs.nixlore.dev>
In-Reply-To: <27270@nixpkgs.nixlore.dev>
References: <27270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27270#issuecomment-314020625
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream problem in linux-4.9.36: https://lkml.org/lkml/2017/7/5/537
