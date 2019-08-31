From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/modules/services/x11/hardware/: add cmt module
Date: Sat, 31 Aug 2019 12:45:21 +0000
Message-ID: <67241.c526827837@nixpkgs.nixlore.dev>
In-Reply-To: <67241@nixpkgs.nixlore.dev>
References: <67241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67241#issuecomment-526827837
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Can you fix all the trailing whitespace please?

Also, I think you might have misunderstood how licenses.nix. The license
in this case appears to just be bsd3, so you can just use that unless
there's something extra specific to ChromiumOS I'm missing?

Finally, commit messages should be in the form described in the Nixpkgs
manual.
