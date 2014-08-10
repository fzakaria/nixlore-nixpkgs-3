From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CImg and WxCam: New Packages
Date: Sun, 10 Aug 2014 15:11:22 +0000
Message-ID: <3519.c51717475@nixpkgs.nixlore.dev>
In-Reply-To: <3519@nixpkgs.nixlore.dev>
References: <3519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3519#issuecomment-51717475
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, sorry my complete lack of understanding on Git...
I started building wxCam, but only after the 1st try I found it needed CImg library. So, I included an expression to install Cimg too.

I think the cleaner way to do it was just to create a new branch for CImg, but when I do it, a branch hides the files contained in the other. So, I decided to build both on the same branch. It is not so bat at all - CImg is very simple indeed, just a huge CImg.h file (and some extra documentation); and WxCam is not so hard to understand too...
