From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell jailbreak script is inserting invalid type fields
Date: Sun, 17 Aug 2014 07:53:50 +0000
Message-ID: <3638.c52415957@nixpkgs.nixlore.dev>
In-Reply-To: <3638@nixpkgs.nixlore.dev>
References: <3638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3638#issuecomment-52415957
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a bug in the Cabal library. I've just tried running the Hakyll cabal file through jailbreak-cabal plus Cabal 1.18.1.3  -- the version shipped with GHC 7.8.3 -- and the output seems fine, i.e. I don't see any broken `type` fields. 

Is it possible that you're running those builds with GHC 7.6.3 or some earlier version, even?
