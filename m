From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 30 Jan 2020 15:35:42 +0000
Message-ID: <78810.c580310265@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-580310265
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But on the other hand we also need to keep nixpkgs usuable. This packages adds 435.2KB of data to nixpkgs that everyone needs to download (Our node-packages.nix is 2.6M with all our packages). I get regularly complaints of people not being able to run `nixpkgs-review` with local evaluation because lack of RAM.
