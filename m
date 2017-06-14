From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Wed, 14 Jun 2017 14:03:06 +0000
Message-ID: <21200.c308441063@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-308441063
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So on darwin the major culprit are things like https://github.com/yesodweb/wai/commit/3e1ffd1689b588c1c8d60591d5b571ad31dade9a and we're back to https://github.com/NixOS/nixpkgs/issues/4504#issuecomment-308439768
