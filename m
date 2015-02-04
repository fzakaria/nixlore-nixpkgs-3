From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library system-fileio tests fail
Date: Wed, 04 Feb 2015 17:52:26 +0000
Message-ID: <6144.c72903326@nixpkgs.nixlore.dev>
In-Reply-To: <6144@nixpkgs.nixlore.dev>
References: <6144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6144#issuecomment-72903326
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it appears to be failing to find a file `¡¢£.txt` in the location the test expects it to be. I suppose I'm working on the assumption that this test passes if you were to just `cabal get` it. I can try to confirm that.
