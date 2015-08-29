From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urjtag: new package
Date: Sat, 29 Aug 2015 18:06:56 +0000
Message-ID: <9533.c136021017@nixpkgs.nixlore.dev>
In-Reply-To: <9533@nixpkgs.nixlore.dev>
References: <9533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9533#issuecomment-136021017
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To do local updates, without copying the whole expression or working in your own nixpkgs fork, you can use `.overrideDerivation`. See https://nixos.org/wiki/Nix_Modifying_Packages#Overriding_Existing_Packages.
