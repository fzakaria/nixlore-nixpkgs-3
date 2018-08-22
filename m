From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 22 Aug 2018 20:50:50 +0000
Message-ID: <43795.c415175234@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-415175234
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I thought so too at first but so far I'm having a pretty good time, at least with C deps of the Haskell world:

https://github.com/nh2/static-haskell-nix/blob/7e41d26eb7403806d6be5f7046efcea3b05442ab/survey/default.nix#L244-L303

For most libs I pass `dontDisableStatic` and get lucky.
