From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile should not use LD_LIBRARY_PATH
Date: Tue, 24 Nov 2015 17:40:47 +0000
Message-ID: <11219.c159351945@nixpkgs.nixlore.dev>
In-Reply-To: <11219@nixpkgs.nixlore.dev>
References: <11219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11219#issuecomment-159351945
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that _unsetting_ `$LD_LIBRARY_PATH` would also cause problems to some programs.
