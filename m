From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Port over Haskell fixes relating to Darwin to NG
Date: Thu, 05 Feb 2015 18:43:06 +0000
Message-ID: <6162.c73101663@nixpkgs.nixlore.dev>
In-Reply-To: <6162@nixpkgs.nixlore.dev>
References: <6162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6162#issuecomment-73101663
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I saw your `dontCheck` function.  Perhaps we should have `dontCheckOn` as well, since it is also a common pattern?
