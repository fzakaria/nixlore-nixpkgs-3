From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: All boot libraries get added to pkgdb
Date: Tue, 19 Jun 2018 04:10:59 +0000
Message-ID: <42069.c398268645@nixpkgs.nixlore.dev>
In-Reply-To: <42069@nixpkgs.nixlore.dev>
References: <42069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42069#issuecomment-398268645
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman it's my understanding that the only impedement to building those separately are see cyclic dependencies (the wired-in stuff, etc). Even if there's exactly one version * configuration that works with GHC, it would be nice to build it separately. Am I missing something?
