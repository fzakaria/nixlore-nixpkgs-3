From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nettools for Darwin
Date: Thu, 07 Jul 2016 14:56:04 +0000
Message-ID: <16764.c231103063@nixpkgs.nixlore.dev>
In-Reply-To: <16764@nixpkgs.nixlore.dev>
References: <16764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16764#issuecomment-231103063
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably, but I think there's lots of cases where something will need to run "hostname" or "ifconfig" for debugging/etc. but not really need the functionality to work.

see fish: https://github.com/NixOS/nixpkgs/blob/31c158ad453547993095b9425a60697738fdac5d/pkgs/shells/fish/default.nix

There's nothing wrong with it being conditional but there's probably some reason they're there
