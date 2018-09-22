From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: init at 0.3.0
Date: Sat, 22 Sep 2018 22:50:26 +0000
Message-ID: <47195.c423778882@nixpkgs.nixlore.dev>
In-Reply-To: <47195@nixpkgs.nixlore.dev>
References: <47195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47195#issuecomment-423778882
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I almost forgot: you need to add your package to `pkgs/top-level/all-packages.nix` to be found at all.
