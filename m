From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pandas: parallelize build
Date: Sat, 21 Mar 2020 07:19:03 +0000
Message-ID: <83004.c602007025@nixpkgs.nixlore.dev>
In-Reply-To: <83004@nixpkgs.nixlore.dev>
References: <83004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83004#issuecomment-602007025
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parallelization on Hydra is often pointless because it has enough occupied cores already.
