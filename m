From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: init at 1.0.07
Date: Sat, 13 Mar 2021 18:01:24 +0000
Message-ID: <86382.c798710414@nixpkgs.nixlore.dev>
In-Reply-To: <86382@nixpkgs.nixlore.dev>
References: <86382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86382#issuecomment-798710414
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my method just used autopatchelf on the binaries to get them to run on nixos. But I can't seem to find the code anymore. After I got a pinephone with thumbdrives, I didn't have much use for ventoy anymore. 

I looked at the compiling document and it doesn't seem that hard to replicate in a nix derivation. From what I remember though, ventoy code has to be included in the usb drive that you use it on and I'm not sure how that would work with ventoy residing in a nix derivation. 

I don't have any motivation to prepare a PR for it myself, but if you get around to it, feel free to ping me I'd love to help, ventoy is a really cool piece of software.
