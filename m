From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Mon, 18 Dec 2017 12:03:29 +0000
Message-ID: <32629.c352407200@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#issuecomment-352407200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I have the same xmonad problem on x86_64-linux (as of a0b51de75d).
- When trying that, I noticed that lots of `*-doc` haskell paths are downloaded to build `xmonad-with-packages` &ndash; they don't seem to be big, but it still surprised me.
