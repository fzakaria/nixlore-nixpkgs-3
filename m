From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.6-reportlab-3.2.0 fails to compile due to missing art_lgpl_2 lib
Date: Sat, 11 Nov 2017 12:49:32 +0000
Message-ID: <31513.c343662501@nixpkgs.nixlore.dev>
In-Reply-To: <31513@nixpkgs.nixlore.dev>
References: <31513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31513#issuecomment-343662501
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you cannot enable sandboxing, but can use a virtual machine and enable sandboxing there, then you may consider disabling building on the machine that does not have sandboxing, and set it up to delegate builds to a Nix installation in the virtual machine.
