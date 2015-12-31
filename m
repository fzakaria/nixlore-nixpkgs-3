From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: dependency on gcc and others
Date: Thu, 31 Dec 2015 10:20:40 +0000
Message-ID: <10244.c168163653@nixpkgs.nixlore.dev>
In-Reply-To: <10244@nixpkgs.nixlore.dev>
References: <10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10244#issuecomment-168163653
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, since b5636e9 perl only has libc and coreutils in its closure. It seems we can do no better.
