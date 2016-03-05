From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overrideDerivation: fix meta handling
Date: Sat, 05 Mar 2016 19:10:45 +0000
Message-ID: <9312.c192710070@nixpkgs.nixlore.dev>
In-Reply-To: <9312@nixpkgs.nixlore.dev>
References: <9312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9312#issuecomment-192710070
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last thing I heard was that @edolstra didn't like it, because it added 12% overhead: https://github.com/NixOS/nixpkgs/issues/10721#issuecomment-154841265. I didn't measure the overhead of the [old fix](https://github.com/Mathnerd314/nixpkgs/commit/788fd51e96a041d35ce5e1e1fc73274deb905638) but it's probably not as bad.
