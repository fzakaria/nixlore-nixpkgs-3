From: "bstrik" <bstrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane backends: libusb libraries are not visible
Date: Tue, 17 Feb 2015 18:15:16 +0000
Message-ID: <6223.c74719757@nixpkgs.nixlore.dev>
In-Reply-To: <6223@nixpkgs.nixlore.dev>
References: <6223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6223#issuecomment-74719757
X-GitHub-Login: bstrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally solved it! The software was distributed from Brother and was made up of precompiled binaries.
All I had to do was change the rpath with patchelf.
Thought I should let you know, sorry for taking your time.
I really start to appreciate this distribution.!!
