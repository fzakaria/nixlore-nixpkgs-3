From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 1.1.0 -> 1.1.1
Date: Sat, 06 Apr 2019 13:46:14 +0000
Message-ID: <59022.c480505414@nixpkgs.nixlore.dev>
In-Reply-To: <59022@nixpkgs.nixlore.dev>
References: <59022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59022#issuecomment-480505414
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji thanks for the review. I re-ran vgo2nix and updated deps.nix. 

Shouldn't `nix-build -A syncthing` have failed for me though? I wonder why it didn't.
