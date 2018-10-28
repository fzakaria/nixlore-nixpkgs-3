From: "adz21c" <adz21c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam won't install - cannot download libvulkan1.deb from any mirror
Date: Sun, 28 Oct 2018 01:29:22 +0000
Message-ID: <49048.c433668762@nixpkgs.nixlore.dev>
In-Reply-To: <49048@nixpkgs.nixlore.dev>
References: <49048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49048#issuecomment-433668762
X-GitHub-Login: adz21c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the steam runtime deb packages have changed. I think @abbradar is just running a mirror of the packages.

I've just checked out release-18.09, ran update-runtime.py, and installed. I can log into steam and stream content from another computer.
