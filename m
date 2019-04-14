From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: install all outputs into the final store path
Date: Sun, 14 Apr 2019 17:37:09 +0000
Message-ID: <59487.c483025185@nixpkgs.nixlore.dev>
In-Reply-To: <59487@nixpkgs.nixlore.dev>
References: <59487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59487#issuecomment-483025185
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this problem with zathura and neovim too, seems like we need buildEnv to support output splitting ? (in another PR maybe).
