From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sikulix
Date: Mon, 22 Jan 2018 20:56:20 +0000
Message-ID: <6463.c359561734@nixpkgs.nixlore.dev>
In-Reply-To: <6463@nixpkgs.nixlore.dev>
References: <6463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6463#issuecomment-359561734
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it is worth, I believe, I managed to build SikuliX on NixOS by using the current versioned releases, reusing this previous work. IDE starts, I can capture screenshots for scripts and execute scripts properly.

https://github.com/datakurre/nix-files/commit/652c4f9656d4ac340143c830b6e165dd7bc4d127

It's still ugly in that on first run it copies libVisionProxy.po into ~/.SikuliX and that probably goes broken once its dependencies are garbage collected, but just removing  ~/.SikuliX seems to be safe.
