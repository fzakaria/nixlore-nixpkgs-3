From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sat, 10 Nov 2018 21:46:10 +0000
Message-ID: <49676.c437623728@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437623728
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

may I ask from which state you built this? I just checked out your branch, built `gin-config` and I don't have `/nix/store/hd5zykp5kcn33qy8m6bc2s33cg0xp873-python3.6-gin-config-0.1.1.2.drv` in my nix store.

Furthermore, please change `buildInputs` back to `propagatedBuildInputs`, then it works again on runtime :)
