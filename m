From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoc: add missing dependencies
Date: Thu, 03 Oct 2013 13:50:54 +0000
Message-ID: <1025.c25621789@nixpkgs.nixlore.dev>
In-Reply-To: <1025@nixpkgs.nixlore.dev>
References: <1025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1025#issuecomment-25621789
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the key point is that the `asciidoc` attribute used by other packages as a dependency refers to a lean and mean version of the expression. A richer variant could be added under a different name, like we do for `gitFull`.
