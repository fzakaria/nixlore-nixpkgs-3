From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: All boot libraries get added to pkgdb
Date: Tue, 19 Jun 2018 04:15:43 +0000
Message-ID: <42069.c398269169@nixpkgs.nixlore.dev>
In-Reply-To: <42069@nixpkgs.nixlore.dev>
References: <42069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42069#issuecomment-398269169
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 probably not all of them, but there are some codegen api/abi dependencies as well. So while I believe reinstalling the *identical* version might work, upgrading them in any form would be rather destructive.

Also not all of them can actually be built without issues outside of the ghc tree. I've recently tried to build integer-gmp outside of ghc, and failed pretty badly. That however is nothing that couldn't be fixed I believe.
