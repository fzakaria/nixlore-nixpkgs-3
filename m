From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp failed to build on macOS High Sierra
Date: Thu, 14 Jun 2018 15:15:13 +0000
Message-ID: <41071.c397332344@nixpkgs.nixlore.dev>
In-Reply-To: <41071@nixpkgs.nixlore.dev>
References: <41071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41071#issuecomment-397332344
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that for now you can run:

> nix run -f channel:nixpkgs-18.03-darwin gimp -c gimp

For an older gimp version (2.8.22).
