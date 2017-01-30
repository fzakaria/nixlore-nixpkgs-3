From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env -i package` as root vs appending to environment.systemPackages
Date: Mon, 30 Jan 2017 08:29:02 +0000
Message-ID: <22250.c276003961@nixpkgs.nixlore.dev>
In-Reply-To: <22250@nixpkgs.nixlore.dev>
References: <22250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22250#issuecomment-276003961
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`environment.systemPackages` is a little different to `nix-env`. It maintains a number of symlinks in  
`/run/current-system/sw/`, while `nix-env` installs them to ~/.nix-profile.
