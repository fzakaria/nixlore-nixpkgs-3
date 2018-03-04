From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-info broken on nixos-rebuild
Date: Sun, 04 Mar 2018 09:57:48 +0000
Message-ID: <36268.c370216291@nixpkgs.nixlore.dev>
In-Reply-To: <36268@nixpkgs.nixlore.dev>
References: <36268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36268#issuecomment-370216291
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for this failure is probably that `nix-daemon` is still running with Nix 1.x. `.attrs.sh` was added in Nix 2.0.
