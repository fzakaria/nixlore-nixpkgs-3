From: "Akii" <Akii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx serving nix store paths sets last-modified header to unix+1 timestamp
Date: Sun, 29 Jul 2018 12:54:29 +0000
Message-ID: <25485.c408675984@nixpkgs.nixlore.dev>
In-Reply-To: <25485@nixpkgs.nixlore.dev>
References: <25485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25485#issuecomment-408675984
X-GitHub-Login: Akii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explanation how to configure nginx to use the hash from the nix path: https://nixos.wiki/wiki/Nginx#Correct_Caching_when_Serving_Static_Files_from_.2Fnix.2Fstore
