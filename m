From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rrdtool: darwin compatibility
Date: Wed, 18 May 2016 22:37:54 +0000
Message-ID: <15396.c220179065@nixpkgs.nixlore.dev>
In-Reply-To: <15396@nixpkgs.nixlore.dev>
References: <15396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15396#issuecomment-220179065
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, dear. Shall I put the `tcl-8_5` `buildInput` behind an `isDarwin` `optional`, or is it worth figuring out why `tcl-8_5` isn't building on Linux?
