From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 1.1.0 -> 1.1.1
Date: Sun, 07 Apr 2019 10:16:21 +0000
Message-ID: <59022.c480577168@nixpkgs.nixlore.dev>
In-Reply-To: <59022@nixpkgs.nixlore.dev>
References: <59022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59022#issuecomment-480577168
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you.
 
> Shouldn't nix-build -A syncthing have failed for me though? I wonder why it didn't.

The build succeeded because all dependencies were already listed in `deps.nix`. 

@GrahamcOfBorg build syncthing
