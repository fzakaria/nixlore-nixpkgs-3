From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sat, 16 Sep 2017 11:58:02 +0000
Message-ID: <9415.c329964212@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-329964212
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just experimented with that https://github.com/guibou/nixGL solution.

It works out of the box for me, and I find the idea elegant (disclaimer: that's my idea ;) and it should be really easy to adapt to any system. It is just a wrapper script, and it does not change anything on the host system. The wrapper script can be installed with nix.

This solves most of my issues with OpenGL on non nix system (with the drawback of needing to call the binary through a wrapper script).
