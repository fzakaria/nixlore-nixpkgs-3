From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Thu, 31 May 2018 17:05:07 +0000
Message-ID: <41242.c393603151@nixpkgs.nixlore.dev>
In-Reply-To: <41242@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#issuecomment-393603151
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If pre-downloading generates a reproducible cache, it could be replaced by a fixed-output derivation.
We have some examples for doing that with mvn: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/exhibitor/default.nix#L19

However then nuget most not update packages if newer versions are available remotely for this to work.
