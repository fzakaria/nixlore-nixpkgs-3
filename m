From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2016 -> 2017
Date: Fri, 15 Dec 2017 19:37:52 +0000
Message-ID: <30332.c352093382@nixpkgs.nixlore.dev>
In-Reply-To: <30332@nixpkgs.nixlore.dev>
References: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332#issuecomment-352093382
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I can confirm what @vcunat sees. The gateways are stuck, ```ipfs get``` is stuck for me now too.

I had two pins made. One on https://www.eternum.io and one on another less reliable host. I wasn't able to download ```xmltex.tar.xz``` (aka ```QmSaR1gEWG2QUWwZSeWdbtadS8WXP6S3sGYbPLczLVRGK4```) even from eternum.io's own ipfs gateway [1]. I can easily download, say, ```xmltex.doc.tar.xz``` though. The problem went away after I started another node that had this pinned...

[1] https://www.eternum.io/ipfs/QmRLK45EC828vGXv5YDaBsJBj2LjMjjA2ReLVrXsasRzy7/texlive-2017/xmltex.tar.xz
