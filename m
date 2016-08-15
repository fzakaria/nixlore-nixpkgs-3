From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-3.8: build shared library on darwin
Date: Mon, 15 Aug 2016 10:05:53 +0000
Message-ID: <17671.c239769353@nixpkgs.nixlore.dev>
In-Reply-To: <17671@nixpkgs.nixlore.dev>
References: <17671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17671#issuecomment-239769353
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I don't think this is a mass darwin rebuild, because it only affects LLVM 3.8, whereas our stdenv still relies on 3.7
