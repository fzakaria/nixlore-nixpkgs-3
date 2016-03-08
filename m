From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: build of trivial packageset fails
Date: Tue, 08 Mar 2016 17:06:20 +0000
Message-ID: <13764.c193870918@nixpkgs.nixlore.dev>
In-Reply-To: <13764@nixpkgs.nixlore.dev>
References: <13764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13764#issuecomment-193870918
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, `nix-build -E 'with import <nixpkgs> {}; with texlive; combine { inherit minted; }` fails with the same error for example.
