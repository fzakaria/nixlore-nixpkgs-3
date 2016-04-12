From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected binary substitution of a leaf package with binary caches disabled
Date: Tue, 12 Apr 2016 15:52:58 +0000
Message-ID: <14201.c208975878@nixpkgs.nixlore.dev>
In-Reply-To: <14201@nixpkgs.nixlore.dev>
References: <14201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14201#issuecomment-208975878
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how often we have such cases. I understand it at first seems reasonable to expect that defining `nix.binaryCaches = [];` really makes the list empty. I fell for this myself when reading this at first, but now I don't think I would want the option system to react that way (it might be personal).
