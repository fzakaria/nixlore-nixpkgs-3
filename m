From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbpfan: improve description, resolves #32266
Date: Sat, 23 Dec 2017 14:29:17 +0000
Message-ID: <32995.c353728851@nixpkgs.nixlore.dev>
In-Reply-To: <32995@nixpkgs.nixlore.dev>
References: <32995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32995#issuecomment-353728851
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like copying description from upstream :-)

I've checked `mbpfan` source code and all it relies on is `applesmc` module, which is indeed present in all Macs and MacBooks. I've ended up with "mbpfan, fan controller daemon for Apple Macs and MacBooks".
