From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build GHC 8.4.2 for android
Date: Wed, 09 May 2018 04:51:04 +0000
Message-ID: <40194.c387619298@nixpkgs.nixlore.dev>
In-Reply-To: <40194@nixpkgs.nixlore.dev>
References: <40194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40194#issuecomment-387619298
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I get exactly the same error if I switch to a git checkout at ghc/ghc@28595b7ab619d9a812cce23a546d7deabb486372 rather than the source dist (though it required adding `autoreconfHook` to the inputs and `./boot` to `preConfigure`).
