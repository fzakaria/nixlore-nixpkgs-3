From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] w3m and ranger fixes
Date: Thu, 26 Nov 2015 00:43:59 +0000
Message-ID: <11222.c159767856@nixpkgs.nixlore.dev>
In-Reply-To: <11222@nixpkgs.nixlore.dev>
References: <11222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11222#issuecomment-159767856
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I fixed everything except @nbp's comments (I don't see
this security thing being merged yet and I don't want to run in front of
the train here), actually checked this to work without X11 (which added
another patch :( ) and fixed nixos to use `w3m-nox` as it should.
