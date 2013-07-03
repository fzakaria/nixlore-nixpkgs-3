From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATI driver trouble
Date: Wed, 03 Jul 2013 13:45:44 +0000
Message-ID: <687.c20416043@nixpkgs.nixlore.dev>
In-Reply-To: <687@nixpkgs.nixlore.dev>
References: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687#issuecomment-20416043
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I did change version and sha256 but it fails to build

I tried opensource ATI driver and [this](https://gist.github.com/anonymous/5913594) firmware package I made and it works:
- I can now change to any ttyX
- dual monitor on kernel 3.4 works (both monitors side by side, not only one picture on both)
- with kernel 3.8 only one monitor at a time works (which is a great achievement)

I do not know what is up with proprietary drivers... but opensource driver works for me, therefore I think this issue should be closed, unless someone wants to fix somehow ati_unfree package.
(I will not close this issue because ati_unfree is not in working state, when I opened the issue I talked about proprietary driver and somehow it is not fair to people who want to use it) 

Thanks everyone that helped me on this!
