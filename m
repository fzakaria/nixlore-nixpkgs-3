From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-wrapper doesn't handle arguments specified in response files
Date: Fri, 23 Dec 2016 15:48:55 +0000
Message-ID: <11762.c269008230@nixpkgs.nixlore.dev>
In-Reply-To: <11762@nixpkgs.nixlore.dev>
References: <11762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11762#issuecomment-269008230
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do want to cherry-pick, you need 1ad1edbb32ce01ba8b47d8e8dad357b0edd6a4dc and 175461e09b4631d87716308431b5f83fb2db396e, but it's probably not worth doing unless you want the ghc change that depends on it (02668d6c6a8e5492be4339d715da570de9fae8f3).
