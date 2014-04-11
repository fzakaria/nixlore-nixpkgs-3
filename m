From: "fmap" <fmap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New derivation: language-c-inline (haskell)
Date: Fri, 11 Apr 2014 02:42:44 +0000
Message-ID: <2203.c40165856@nixpkgs.nixlore.dev>
In-Reply-To: <2203@nixpkgs.nixlore.dev>
References: <2203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2203#issuecomment-40165856
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set `doCheck` to false, as the package maintainers haven't properly configured the test runner -- the generated ObjC files aren't compiled.
