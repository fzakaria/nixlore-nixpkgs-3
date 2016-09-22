From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Z3 package can't find libz3.dylib at run-time on Darwin
Date: Thu, 22 Sep 2016 08:27:48 +0000
Message-ID: <16357.c248841630@nixpkgs.nixlore.dev>
In-Reply-To: <16357@nixpkgs.nixlore.dev>
References: <16357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16357#issuecomment-248841630
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a bug in Cabal. Cabal has all the information it needs to make things work, but apparently fails to do so.
