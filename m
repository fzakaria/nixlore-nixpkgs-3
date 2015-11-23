From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile should not use LD_LIBRARY_PATH
Date: Mon, 23 Nov 2015 09:33:03 +0000
Message-ID: <11219.c158887334@nixpkgs.nixlore.dev>
In-Reply-To: <11219@nixpkgs.nixlore.dev>
References: <11219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11219#issuecomment-158887334
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so it looks like zathura is using gtk 3.18 and pango 3.16, but gtk 3.18 closure has pango 3.18 instead. So, again, it must be an `LD_LIBRARY_PATH` somewhere.
