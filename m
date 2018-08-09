From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 2.1.0 -> 2.5.0
Date: Thu, 09 Aug 2018 10:18:00 +0000
Message-ID: <44698.c411709832@nixpkgs.nixlore.dev>
In-Reply-To: <44698@nixpkgs.nixlore.dev>
References: <44698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44698#issuecomment-411709832
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might need to inherit `AVFoundation` from the apple frameworks, like  [here](https://github.com/NixOS/nixpkgs/blob/1d4de0d552ae9aa66a5b8dee5fb0650a4372d148/pkgs/top-level/all-packages.nix#L11240)
