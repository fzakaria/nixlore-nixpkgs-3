From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use nix 2.0 commands in nixos-rebuild
Date: Fri, 24 Aug 2018 18:23:43 +0000
Message-ID: <45595.c415842402@nixpkgs.nixlore.dev>
In-Reply-To: <45595@nixpkgs.nixlore.dev>
References: <45595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45595#issuecomment-415842402
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's possible. You need to `nix log` the thing that was being built. We could make that easy by e.g. printing the command that we're about to execute before we execute it (or if we're being really clever, only if it fails).
