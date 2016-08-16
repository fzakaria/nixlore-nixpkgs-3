From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glibc-2.24 available upstream
Date: Tue, 16 Aug 2016 19:43:46 +0000
Message-ID: <17662.c240215186@nixpkgs.nixlore.dev>
In-Reply-To: <17662@nixpkgs.nixlore.dev>
References: <17662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17662#issuecomment-240215186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RamKromberg: our gcc is 5.4.0 on master, but we still have 5.3.0 on 16.03. That could be backported, though I remember we did have to fixup a few packages due to some math include changes.
