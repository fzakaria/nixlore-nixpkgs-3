From: "colepearson27" <colepearson27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add initialHashedPasswordFile option
Date: Wed, 16 Dec 2026 23:49:14 +0000
Message-ID: <359104.c7789641943@nixpkgs.nixlore.dev>
In-Reply-To: <359104@nixpkgs.nixlore.dev>
References: <359104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359104#issuecomment-7789641943
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does still seem to be a problem as agenix only give you a filepath to give to other nix expressions instead of the string of the decrypted contents of the secret file.
