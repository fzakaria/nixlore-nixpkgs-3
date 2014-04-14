From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: procps fails to build on Darwin
Date: Mon, 14 Apr 2014 00:09:43 +0000
Message-ID: <2227.c40324541@nixpkgs.nixlore.dev>
In-Reply-To: <2227@nixpkgs.nixlore.dev>
References: <2227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2227#issuecomment-40324541
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason I wanted it was for the `watch` utility, which does work on Darwin.  Homebrew has a separate installation target for `watch`, so maybe we can do that too.
