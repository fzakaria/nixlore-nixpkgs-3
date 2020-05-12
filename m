From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: 0.15.0 -> 0.15.1
Date: Tue, 12 May 2020 20:22:43 +0000
Message-ID: <87622.c627572915@nixpkgs.nixlore.dev>
In-Reply-To: <87622@nixpkgs.nixlore.dev>
References: <87622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87622#issuecomment-627572915
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I just confirmed the issue I'm getting in the macOS sandbox for `bat` also reproduces with `ffsend`. Something must have changed in nixpkgs related to the `cargo vendor` step, unrelated to `bat`.
