From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: add openssh to PATH
Date: Wed, 22 Jan 2020 05:21:41 +0000
Message-ID: <78107.c577012848@nixpkgs.nixlore.dev>
In-Reply-To: <78107@nixpkgs.nixlore.dev>
References: <78107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78107#issuecomment-577012848
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, as someone that was trying out `morph` in a `nix-shell --pure` just now, I would expect that it'd be wrapped so that it "just worked" with SSH. A Go-based SSH implementation is neat, but makes e.g. using SSH keys on a smart card via the SSH agent more annoying, doesn't support everything in my `~/.ssh/config`, etc.

Very +1 to wrapping the binary.
