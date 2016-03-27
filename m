From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bower2nix 2.1.0 -> 3.0.1
Date: Sun, 27 Mar 2016 18:34:30 +0000
Message-ID: <14243.c202118112@nixpkgs.nixlore.dev>
In-Reply-To: <14243@nixpkgs.nixlore.dev>
References: <14243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14243#issuecomment-202118112
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so I'd personally prefer to have bower2nix as a normal node package (so its dependencies are automatically managed etc.) and then have an override in `node-packages.nix` to add a `postInstall` or similar, but it's not really a huge deal and I don't maintain the node stuff anymore. @offlinehacker , thoughts?
