From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox does not build with NixOS unstable
Date: Tue, 26 Jul 2016 18:55:12 +0000
Message-ID: <17280.c235368578@nixpkgs.nixlore.dev>
In-Reply-To: <17280@nixpkgs.nixlore.dev>
References: <17280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17280#issuecomment-235368578
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like linux 4.7 is incompatible with Virtualbox 5.0.20.

5.1.2 is out so we probably can just update to that.
