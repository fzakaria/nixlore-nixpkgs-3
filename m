From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop Cinnamon support
Date: Mon, 28 Apr 2014 21:08:21 +0000
Message-ID: <2384.c41613794@nixpkgs.nixlore.dev>
In-Reply-To: <2384@nixpkgs.nixlore.dev>
References: <2384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2384#issuecomment-41613794
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages probably work, only they are useless without the unpackaged rest. But we could still set `meta.broken`, so they don't appear in `nix-env -q`.
