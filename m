From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 15:52:31 +0000
Message-ID: <7611.c97113503@nixpkgs.nixlore.dev>
In-Reply-To: <7611@nixpkgs.nixlore.dev>
References: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611#issuecomment-97113503
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't put `bashCompletion`into `systemPackages`. Having `programs.bash.enableCompletion = true` is sufficient to enable it.
