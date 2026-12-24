From: "jy549883" <jy549883@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitComet: kernel panic
Date: Thu, 24 Dec 2026 01:20:42 +0000
Message-ID: <606467.c8015877529@nixpkgs.nixlore.dev>
In-Reply-To: <606467@nixpkgs.nixlore.dev>
References: <606467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606467#issuecomment-8015877529
X-GitHub-Login: jy549883
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224012042.1rekZltuSRYT6jrZsz2Ri3oKbkyYRL5Nna7NE5EVKtw@z>

I have had this same issue with other packages distributed with NixPkgs / flakes that use OpenGL, so I can confidently say it will not help.

Note: I had to install github:nix-community/nixGL#nixGLIntel to get it to work without crashing.
