From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplusToolbox: 1.5.7 -> 1.6.0
Date: Sun, 04 Aug 2019 18:58:16 +0000
Message-ID: <65948.c518027474@nixpkgs.nixlore.dev>
In-Reply-To: <65948@nixpkgs.nixlore.dev>
References: <65948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65948#issuecomment-518027474
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's preferable to use a bundled jre if at all avoidable. It makes it more difficult to override its behaviour etc. with regular nix approaches. Has it become more difficult to use our own?
