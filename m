From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmobar - needs a patch to use the DateZone plugin
Date: Sun, 10 Nov 2019 10:18:04 +0000
Message-ID: <73152.c552181396@nixpkgs.nixlore.dev>
In-Reply-To: <73152@nixpkgs.nixlore.dev>
References: <73152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73152#issuecomment-552181396
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK. I figured out how to get a patch applied. The magic happens in `nixpkgs/pkgs/development/haskell-modules/configuration-nix.nix`.

No worries, I'll fix this issue.
