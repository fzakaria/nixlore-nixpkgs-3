From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Enable /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 10:28:31 +0000
Message-ID: <5819.c70403045@nixpkgs.nixlore.dev>
In-Reply-To: <5819@nixpkgs.nixlore.dev>
References: <5819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70403045
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do you need this, it's like 10 years step backward.

Because init systems come and go and POSIX shell scripts are still 
runnable.

I also do many things in ten-years-ago style because these are the real
stable interfaces and not transient wrappers. Of course, ip and iw are
younger, but they are also here to stay and they are not too limiting.

For many small things that are relevant only for one computer the script
is there since forever, and adapting it into a correct systemd unit does
not pay off in any sense.
