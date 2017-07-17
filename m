From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: temp fix for font size on Retina displays
Date: Mon, 17 Jul 2017 22:20:52 +0000
Message-ID: <27392.c315902059@nixpkgs.nixlore.dev>
In-Reply-To: <27392@nixpkgs.nixlore.dev>
References: <27392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27392#issuecomment-315902059
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I think I messed up my testing.  You are right, this patch does make things better for me too.

It does make some fonts smaller than they should be (in Leksah at least).  The ones it makes smaller though (at least in Leksah) have easy configuration options to make them bigger again.
