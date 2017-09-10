From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stable channel on top of release-XX.XX branches
Date: Sun, 10 Sep 2017 21:22:47 +0000
Message-ID: <25479.c328372970@nixpkgs.nixlore.dev>
In-Reply-To: <25479@nixpkgs.nixlore.dev>
References: <25479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25479#issuecomment-328372970
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're welcome :) You can start testing as always by overriding nixpkgs channel:

`nix-channel --add https://nixos.org/channels/nixpkgs-17.09-darwin`
