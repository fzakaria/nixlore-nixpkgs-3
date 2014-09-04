From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Thu, 04 Sep 2014 22:03:31 +0000
Message-ID: <3661.c54552049@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-54552049
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there are some packages that fail to build as `-I/usr/include` is an argument for `clang` in addition to the SDK includes. One example of this is PHP 5.4. I haven't been able to work out how to remove the additional `-I/usr/include`, so if anyone has an idea on how to do this, that will be my last concern with this PR.
