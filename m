From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups-config broken with b8685dd (nixos-unstable)
Date: Mon, 27 Mar 2017 16:52:09 +0000
Message-ID: <24339.c289514187@nixpkgs.nixlore.dev>
In-Reply-To: <24339@nixpkgs.nixlore.dev>
References: <24339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24339#issuecomment-289514187
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I just tested some fixup of `cups-config` and those error lines are gone from the build log of `cups-dymo`, but the fatal ones like `error: 'FILE' does not name a type` don't go away and don't seem related.
