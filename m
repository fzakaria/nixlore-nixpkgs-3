From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glibc-2.24 available upstream
Date: Tue, 16 Aug 2016 20:39:42 +0000
Message-ID: <17662.c240230912@nixpkgs.nixlore.dev>
In-Reply-To: <17662@nixpkgs.nixlore.dev>
References: <17662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17662#issuecomment-240230912
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lancelotsix: I don't think sandboxed builders can even see `/var/run/current-system`. I'd try with sandboxing first, although it will certainly be a plus if it builds even without it.
