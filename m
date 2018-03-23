From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Cross Compiling Haskell Packages] Split `Setup` into a separate derivation.
Date: Fri, 23 Mar 2018 13:36:38 +0000
Message-ID: <37691.c375666894@nixpkgs.nixlore.dev>
In-Reply-To: <37691@nixpkgs.nixlore.dev>
References: <37691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37691#issuecomment-375666894
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes!!! This is much better than the duplication I suggested to you as a stop gap. It also moves us closer to derivation-per-component, which we really ought to do.
