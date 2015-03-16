From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -u fails due to haskell-mtl
Date: Mon, 16 Mar 2015 20:20:13 +0000
Message-ID: <6840.c81916398@nixpkgs.nixlore.dev>
In-Reply-To: <6840@nixpkgs.nixlore.dev>
References: <6840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6840#issuecomment-81916398
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is in the building stage, before considering any environment issues (thus independent of that). I confirm the problem persists even on recent master (channel is a few weeks behind, currently). /cc @peti.
