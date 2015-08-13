From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc fails to build non-deterministically
Date: Thu, 13 Aug 2015 19:29:56 +0000
Message-ID: <9212.c130812614@nixpkgs.nixlore.dev>
In-Reply-To: <9212@nixpkgs.nixlore.dev>
References: <9212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9212#issuecomment-130812614
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried rebuilding `gcc5` four times on an idle 8-core without a problem. I did have a problem with `gcc49` on that machine, so it really seems to have been fixed upstream somehow.
