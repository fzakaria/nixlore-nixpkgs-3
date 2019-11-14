From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix unknown compiler error
Date: Thu, 14 Nov 2019 21:52:06 +0000
Message-ID: <73423.c554097052@nixpkgs.nixlore.dev>
In-Reply-To: <73423@nixpkgs.nixlore.dev>
References: <73423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73423#issuecomment-554097052
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocks the channel, should we promote this change to merge to master?

While I don't really agree with the i686 minimal iso blocking the channel https://github.com/NixOS/nixpkgs/commit/93aa83deb4923a2362814d952495aeab3ec49288, I'm guessing we might also need to change nixos-channel-scripts.
