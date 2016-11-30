From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fails to install nixos
Date: Wed, 30 Nov 2016 13:56:27 +0000
Message-ID: <20783.c263879062@nixpkgs.nixlore.dev>
In-Reply-To: <20783@nixpkgs.nixlore.dev>
References: <20783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20783#issuecomment-263879062
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can definitely do a `nix-channel --upgrade` before running `nixos-install`, I have done that before.
That should fix the issue.
