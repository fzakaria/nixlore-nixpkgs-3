From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sat, 17 Feb 2018 22:51:39 +0000
Message-ID: <9415.c366477313@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-366477313
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guibou, how does  `nixGLNvidia` address the case when the Nixpkgs-provided nVidia client-side component version doesn't match the nVidia host side?  In my experience it's often a crash, which is why `nix-install-vendor-gl` goes to the pains of version detection etc..
