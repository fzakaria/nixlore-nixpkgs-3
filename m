From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-7.0.4-binary build failure: ghc-cabal unsupported operation
Date: Fri, 04 Apr 2014 01:08:25 +0000
Message-ID: <286.c39522983@nixpkgs.nixlore.dev>
In-Reply-To: <286@nixpkgs.nixlore.dev>
References: <286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286#issuecomment-39522983
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti It looks like we're still using `7.0.4` to bootstrap some of our ghcs, do we want to fix that?
