From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 243.4 -> 243.7
Date: Tue, 25 Feb 2020 03:21:39 +0000
Message-ID: <80480.c590663008@nixpkgs.nixlore.dev>
In-Reply-To: <80480@nixpkgs.nixlore.dev>
References: <80480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80480#issuecomment-590663008
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an eval that had the rebuild for the NetworkManager update for 20.03 https://hydra.nixos.org/eval/1572028. It's not the most massive rebuild, but I guess we should merge `staging-20.03` into `release-20.03` before integrating this?
