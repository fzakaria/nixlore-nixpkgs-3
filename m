From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt510 binaries broken on 18.03 on non-NixOS
Date: Tue, 15 May 2018 23:38:00 +0000
Message-ID: <38832.c389347932@nixpkgs.nixlore.dev>
In-Reply-To: <38832@nixpkgs.nixlore.dev>
References: <38832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38832#issuecomment-389347932
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [this post on the Arch Linux forum](https://bbs.archlinux.org/viewtopic.php?pid=1755257#p1755257) qt 5.10 requires kernel support for renameat2 or something?

If so, that could be the problem for me.  I'm not sure of the easiest way to determine if the kernel I'm running supports it, but seems like a reasonable explanation....

Does that explanation fit the problem you're seeing, @knedlsepp ?
