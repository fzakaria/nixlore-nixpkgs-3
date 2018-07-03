From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add `pkgs.haskell.lib.packagesFromDirectory` utility
Date: Tue, 03 Jul 2018 22:15:18 +0000
Message-ID: <42923.c402307682@nixpkgs.nixlore.dev>
In-Reply-To: <42923@nixpkgs.nixlore.dev>
References: <42923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42923#issuecomment-402307682
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth: It's lazy, so it will only attempt to read files if you try to access the corresponding attribute and ignore any other files

However, I agree that it should probably take an attribute set as an argument for ease of extension later
