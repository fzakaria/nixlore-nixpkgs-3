From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate replacing makeWrapper shell script with an executable
Date: Sat, 23 Nov 2013 08:37:32 +0000
Message-ID: <1263.c29128481@nixpkgs.nixlore.dev>
In-Reply-To: <1263@nixpkgs.nixlore.dev>
References: <1263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1263#issuecomment-29128481
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certainly benchmarks first for this case. Opaqueness is a disadvantage. As bash is used so frequently (and with deps it isn't so big, so all is likely cached), I think it should load fast, but one can never be sure.
