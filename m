From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Compile glibc without -fstack-protector.
Date: Fri, 22 Jun 2012 22:17:08 +0000
Message-ID: <1.c6519596@nixpkgs.nixlore.dev>
In-Reply-To: <1@nixpkgs.nixlore.dev>
References: <1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1#issuecomment-6519596
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the stdenv concern is why I suggested we look into using stack protection more completely. No idea whether stack protection needs to be in all packages to be useful in any.
