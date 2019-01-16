From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create compilation database for C/C++ packages
Date: Wed, 16 Jan 2019 07:46:53 +0000
Message-ID: <53832.c454683191@nixpkgs.nixlore.dev>
In-Reply-To: <53832@nixpkgs.nixlore.dev>
References: <53832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53832#issuecomment-454683191
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean that the paths referred to by the compilation database won't exist, since they refer to /build which only exists in the build sandbox.
