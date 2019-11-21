From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pymc3 does not install on macos
Date: Thu, 21 Nov 2019 19:06:47 +0000
Message-ID: <73034.c557227905@nixpkgs.nixlore.dev>
In-Reply-To: <73034@nixpkgs.nixlore.dev>
References: <73034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73034#issuecomment-557227905
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twhitehead Yes you are correct, darwin stdenv doesn't provide "g++", the C++ compiler is "clang++". The bash should be the same as on linux.
