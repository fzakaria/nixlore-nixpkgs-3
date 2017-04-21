From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document haskell package update process
Date: Fri, 21 Apr 2017 08:37:52 +0000
Message-ID: <24849.c296128776@nixpkgs.nixlore.dev>
In-Reply-To: <24849@nixpkgs.nixlore.dev>
References: <24849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24849#issuecomment-296128776
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, the normal mechanism for updating the Haskell package set is https://github.com/NixOS/cabal2nix/blob/master/update-nixpkgs.sh, which is run automatically in regular intervals. That is a very simple and straight-forward shell script, so I'm not sure what kind of questions you'd like to see answered in documentation. Do you have any questions?
