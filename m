From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot compile gnutls (ftp problem)
Date: Tue, 28 Nov 2017 20:09:28 +0000
Message-ID: <32147.c347648277@nixpkgs.nixlore.dev>
In-Reply-To: <32147@nixpkgs.nixlore.dev>
References: <32147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32147#issuecomment-347648277
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks. I tried to speak with people from curl in IRC:

> interesting. I just tried, and it works with --ftp-method nocwd and --ftp-method singlecwd, but not withmulticwd, which IIRC is there because not having that breaks some servers...

Maybe it can help somehow to get a working version, but it may be possible that it break other servers... No idea if it's possible to choose this option only for this specific package.
