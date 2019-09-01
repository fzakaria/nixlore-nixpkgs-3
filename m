From: "Huddo121" <Huddo121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add bs-platform
Date: Sun, 01 Sep 2019 05:18:59 +0000
Message-ID: <66914.c526887645@nixpkgs.nixlore.dev>
In-Reply-To: <66914@nixpkgs.nixlore.dev>
References: <66914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66914#issuecomment-526887645
X-GitHub-Login: Huddo121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Argh, good spot, you're right, I just tried this out on my NixOS machine and it crapped out. I must have already had Ninja laying around when I first tried to nixify this. I've settled on using the JS ecosystem tools from within a nix-shell for now, I'll close this PR, as it seems like it might be tricky to deal with their `scripts/install.js` script and there's an alternative approach.
