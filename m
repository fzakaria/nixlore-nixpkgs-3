From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv (breaking texlive): allow very big lists to be passed
Date: Tue, 13 Oct 2015 15:32:45 +0000
Message-ID: <9757.c147752057@nixpkgs.nixlore.dev>
In-Reply-To: <9757@nixpkgs.nixlore.dev>
References: <9757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9757#issuecomment-147752057
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was browsing the Nix manual and found passAsFile, this seems like an ideal case for it.
