From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Sun, 13 Oct 2019 04:53:39 +0000
Message-ID: <70980.c541386299@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-541386299
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a package called `selinux-python`, is it what you are looking for ?
I tried to `import selinux` with it but it failed so maybe not, or maybe it needs some tweaks, I would expect such a package to live in python-packages.nix instead of all-packages.nix
