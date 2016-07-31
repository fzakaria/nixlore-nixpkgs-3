From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.47.1 -> 7.50.0
Date: Sun, 31 Jul 2016 13:19:59 +0000
Message-ID: <17152.c236429511@nixpkgs.nixlore.dev>
In-Reply-To: <17152@nixpkgs.nixlore.dev>
References: <17152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17152#issuecomment-236429511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_CFLAGS_COMPILE = "-fpermissive"` should fix those cases, as suggested by the error message.
