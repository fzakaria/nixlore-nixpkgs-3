From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon: init at 1.0.7
Date: Wed, 01 Aug 2018 23:29:59 +0000
Message-ID: <44269.c409757987@nixpkgs.nixlore.dev>
In-Reply-To: <44269@nixpkgs.nixlore.dev>
References: <44269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44269#issuecomment-409757987
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i donno how to solve this. --run "cd $out/share/photon"  is a bad idea since it runs in the nix-store so it can't save file. My previous iteration would work with --user-agent defined at command time.
