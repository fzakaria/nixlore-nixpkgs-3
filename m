From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Fri, 15 Mar 2019 00:53:39 +0000
Message-ID: <37864.c473119589@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-473119589
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rkoe My understanding is that the problem is well summarized by https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-345141502
To troubleshoot it, look at what is installed in your system (e.g. `nix-env -q` or NixOS configuration) and bringing an incompatible Qt, remove that.
