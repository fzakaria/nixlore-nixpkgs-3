From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Specify /bin/sh shell when running a bourne shell script as the user
Date: Mon, 11 May 2020 11:32:20 +0000
Message-ID: <87414.c626646656@nixpkgs.nixlore.dev>
In-Reply-To: <87414@nixpkgs.nixlore.dev>
References: <87414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87414#issuecomment-626646656
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I now fail to invent a problematic scenario, and I agree that in a non-Nix-expanded Python file using the store path to shell is nice but not free.
