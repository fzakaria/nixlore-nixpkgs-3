From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtermkey: 0.20 -> 0.22
Date: Mon, 15 Apr 2019 13:08:09 +0000
Message-ID: <59570.c483244061@nixpkgs.nixlore.dev>
In-Reply-To: <59570@nixpkgs.nixlore.dev>
References: <59570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59570#issuecomment-483244061
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not the same as https://github.com/neovim/neovim/issues/9630
because there it was crashing in sprintf, while here it crashes in strequal.
