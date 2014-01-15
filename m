From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Wed, 15 Jan 2014 00:11:19 +0000
Message-ID: <1157.c32322340@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-32322340
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that ghc is buildable without xcodebuild patch in stdenv if I applied the previous patches. See d8eb6cb00c8f20af01e9bbdfff5927d0ec85a749 with which I installed ghc. I am going to make a pull request for ghc on darwin soon based on these patches.
