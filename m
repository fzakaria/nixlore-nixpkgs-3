From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Distribute `nixos-rebuild` with non-nixos nix distribution
Date: Sun, 09 Aug 2020 09:10:26 +0000
Message-ID: <44135.c671027633@nixpkgs.nixlore.dev>
In-Reply-To: <44135@nixpkgs.nixlore.dev>
References: <44135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44135#issuecomment-671027633
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry but apparently bringing nixos modules into all-packages scope apparently makes nix evaluation a lot slower. There are people who want to use nix on machines with little RAM. I don't think its too much to ask to use one of one-liners posted above. If you are interested in improving the situation consider making them more visible by adding them to the manual or the nixos wiki.
