From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: init at 0.10.1
Date: Sun, 05 Apr 2020 03:46:01 +0000
Message-ID: <83851.c609257866@nixpkgs.nixlore.dev>
In-Reply-To: <83851@nixpkgs.nixlore.dev>
References: <83851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83851#issuecomment-609257866
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible with recursive nix, but I am unsure how to do it only using yarn, as cache it produces seems to be non-deterministic. Maybe I can just package binary for now, and later when we find better solution, can build from source.
