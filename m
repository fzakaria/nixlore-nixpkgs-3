From: "xor-xor" <xor-xor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Thu, 31 Dec 2015 13:35:57 +0000
Message-ID: <11467.c168194174@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-168194174
X-GitHub-Login: xor-xor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the same error as originally reported by @lethalman (`CommandLine Error: Option 'no-x86-call-frame-opt'` etc.) - but instead of a virtualbox, I got this on my host OS (after I did `nix-channel --update` followed by `nixos-rebuild switch`; I'm on `nixos-unstable`, btw).

Thankfully, I had my previous configuration available :wink:

Happy to provide any further info, if needed.
