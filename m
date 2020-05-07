From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Thu, 07 May 2020 11:10:20 +0000
Message-ID: <86122.c625188885@nixpkgs.nixlore.dev>
In-Reply-To: <86122@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#issuecomment-625188885
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue now is it also uses different configuration folder in home, so that means users need to copy their configs under `code-oss` folder, i don't want to replace something and break user configurations. I can make `vscode` compatible `product.json` configuration and build, but i maybe would like to leave this (original one) as is.
