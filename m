From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/haskellPackages: add nativeBuildInputs to shell env
Date: Thu, 21 Dec 2017 14:26:43 +0000
Message-ID: <28033.c353363849@nixpkgs.nixlore.dev>
In-Reply-To: <28033@nixpkgs.nixlore.dev>
References: <28033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28033#issuecomment-353363849
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel,

> I don't understand how to configure Cabal to find foreign dependencies in Nix.

you'll find plenty of examples at https://github.com/basvandijk/nix-workshop/blob/master/03-finding-system-libraries/run.sh. Unfortunately, the talk that went with that repo wasn't recorded (as I hoped it would be), so the material is a little terse. Given your background, however, I'm confident that you'll be able to follow the examples just fine.
