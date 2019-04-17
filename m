From: "what-the-functor" <what-the-functor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 17 Apr 2019 14:07:02 +0000
Message-ID: <53120.c484105032@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-484105032
X-GitHub-Login: what-the-functor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the macOS version of VirtualBox provides kernel extensions.  A macOS derivation for VirtualBox would require nix-darwin, and support for kernel extensions https://github.com/LnL7/nix-darwin/pull/91.
