From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure invoked by nixops runs out of memory (OOM) on low mem systems
Date: Thu, 12 Apr 2018 04:41:38 +0000
Message-ID: <38808.c380676138@nixpkgs.nixlore.dev>
In-Reply-To: <38808@nixpkgs.nixlore.dev>
References: <38808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38808#issuecomment-380676138
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `nix-copy-closure` invokes `nix copy` or uses the same code, I suppose it could be a dupe. Again though, this only started happening a month or two ago on master, so that would indicate that something changed recently with `nix-copy-closure` in particular.
