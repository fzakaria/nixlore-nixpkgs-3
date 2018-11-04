From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: fix darwin build
Date: Sun, 04 Nov 2018 15:53:24 +0000
Message-ID: <49708.c435681035@nixpkgs.nixlore.dev>
In-Reply-To: <49708@nixpkgs.nixlore.dev>
References: <49708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49708#issuecomment-435681035
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently the bundled llvm version also loads symbols from the external llvm version?
This seems wrong to me.
