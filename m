From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra fails at runtime due to buildPerlPackage changes
Date: Tue, 05 Nov 2019 13:42:45 +0000
Message-ID: <72783.c549827532@nixpkgs.nixlore.dev>
In-Reply-To: <72783@nixpkgs.nixlore.dev>
References: <72783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72783#issuecomment-549827532
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overall issue might be solved in the Perl infrastructure of nixpkgs, however I experienced exactly this when I prepared a Hydra bump last weekend (but lacked time to dig in). I'll prepare a PR to unbreak Hydra now, but don't have a strong opinion about how to fix this perl-wide.
