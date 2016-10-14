From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre doesn't build with PaX
Date: Fri, 14 Oct 2016 23:16:34 +0000
Message-ID: <19468.c253941783@nixpkgs.nixlore.dev>
In-Reply-To: <19468@nixpkgs.nixlore.dev>
References: <19468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19468#issuecomment-253941783
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the appropriate solution is to use an RBAC policy that disables certain PaX protections for nix build users. Patching packages to permit them to _build_ on a grsec system does not seem worthwhile to me.
