From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apacheHttpd package options cannot be properly overridden
Date: Mon, 23 Nov 2015 15:58:16 +0000
Message-ID: <11226.c158978490@nixpkgs.nixlore.dev>
In-Reply-To: <11226@nixpkgs.nixlore.dev>
References: <11226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11226#issuecomment-158978490
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or let callPackage/override use the old pkgs when checking if it's a function/set ? But I guess we don't have enough context for that...
