From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build -A ignore overlays
Date: Sun, 25 Aug 2019 13:57:47 +0000
Message-ID: <67397.c524632548@nixpkgs.nixlore.dev>
In-Reply-To: <67397@nixpkgs.nixlore.dev>
References: <67397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67397#issuecomment-524632548
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build -I nixpkgs-overlays= -A sdrangel` could help here

An empty line don't work, setting it to a random dir does but it is not the most elegant fix ^
