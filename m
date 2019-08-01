From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Permission denied when mounting Android device
Date: Thu, 01 Aug 2019 22:31:47 +0000
Message-ID: <65626.c517481344@nixpkgs.nixlore.dev>
In-Reply-To: <65626@nixpkgs.nixlore.dev>
References: <65626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65626#issuecomment-517481344
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well its sort of expected, in the sense that some things are known to not work perfectly when using nix-env / nix-shell. But I think the general feeling is that if something can be made to work with nix-shell / nix-env, it should be. So I would keep it open, at least until we know what exactly is causing the difference in behaviour.
