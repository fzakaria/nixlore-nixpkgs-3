From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solvespace release-17.09
Date: Wed, 20 Dec 2017 00:21:05 +0000
Message-ID: <32819.c352927171@nixpkgs.nixlore.dev>
In-Reply-To: <32819@nixpkgs.nixlore.dev>
References: <32819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32819#issuecomment-352927171
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nickbeljaev The fix is not yet in `nixos-17.09` so it will crash. You can see how old the channels are here: https://howoldis.herokuapp.com/. You can either wait for the channel build to complete or use `nixos-17.09-small` which already has the fix included.

Not sure what you mean by “installed exactly”.
