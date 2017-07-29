From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Sat, 29 Jul 2017 11:32:42 +0000
Message-ID: <27209.c318823905@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#issuecomment-318823905
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti could you disable these builds or significantly reduce the amount of shares it has. As with the previous Haskell jobset it has 8 times the shares staging has thereby completely stalling staging.
