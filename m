From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 02 Apr 2016 14:51:51 +0000
Message-ID: <7701.c204728559@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-204728559
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best I could come with is a slight binutils downgrade, done through (partial) reversal of two @edolstra's commits in cf0fc206 and dae53037a5.

I haven't pushed that into the official branch yet, but my whole system builds fine now. Any better suggestions?
