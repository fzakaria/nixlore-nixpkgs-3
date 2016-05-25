From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.3 -> 2.9.4 for three CVEs
Date: Wed, 25 May 2016 16:50:46 +0000
Message-ID: <15697.c221636978@nixpkgs.nixlore.dev>
In-Reply-To: <15697@nixpkgs.nixlore.dev>
References: <15697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15697#issuecomment-221636978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, there's a significant "regression" http://hydra.nixos.org/build/36154318/nixlog/1/raw. It might be that just some invalid code was previously accepted; I don't know ATM.
