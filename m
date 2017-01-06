From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries are not stripped
Date: Fri, 06 Jan 2017 13:00:30 +0000
Message-ID: <21667.c270899104@nixpkgs.nixlore.dev>
In-Reply-To: <21667@nixpkgs.nixlore.dev>
References: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-270899104
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is only a problem/confusion in the output from `file`.  Stripping debug symbols, i.e. running `strip -S`, does **not** make the "not stripped" text go away.
