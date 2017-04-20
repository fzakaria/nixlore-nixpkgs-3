From: "snyh" <snyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: fix preFixup failing
Date: Thu, 20 Apr 2017 08:38:01 +0000
Message-ID: <24942.c295635387@nixpkgs.nixlore.dev>
In-Reply-To: <24942@nixpkgs.nixlore.dev>
References: <24942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24942#issuecomment-295635387
X-GitHub-Login: snyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm I use buildGoPackage for library packages which hasn't any main .

Because there has many go programs which can't just simply use `go get` to build.  And program like this also has many go dependencies.   I want use buildGoPackage to build this go dependencies and then use normal stdenv with this dependencies. 

Or is there has better way to build programs which can't  simply use `go get`
