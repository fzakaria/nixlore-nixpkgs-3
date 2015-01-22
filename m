From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop doesn't work out of the box
Date: Thu, 22 Jan 2015 20:55:11 +0000
Message-ID: <5424.c71096732@nixpkgs.nixlore.dev>
In-Reply-To: <5424@nixpkgs.nixlore.dev>
References: <5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5424#issuecomment-71096732
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That linked-list corruption is most likely an upstream issue. I tried to find a place to report upstream, but I found none; I thought about writing to their mailing-list, but my Firefox will completely refuse to display the [link target](https://lists.01.org/mailman/listinfo/powertop) due to them using SSLv3. (And it's error during glibc finishing code, so backtrace won't say what corrupted the list.)
