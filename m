From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: replace the dbPassword option with dbPasswordFile
Date: Fri, 24 Mar 2017 17:47:44 +0000
Message-ID: <24146.c289095299@nixpkgs.nixlore.dev>
In-Reply-To: <24146@nixpkgs.nixlore.dev>
References: <24146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24146#issuecomment-289095299
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight thanks and I agree that `AUTH_KEY` and so forth should not be placed in the Nix store as well. However at the moment the wordpress module doesn't set these parameters so (apart from the `dbPassword` option) users aren't currently being forced to do something unsafe.
