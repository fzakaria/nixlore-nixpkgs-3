From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 22 Aug 2018 17:34:37 +0000
Message-ID: <45058.c415114978@nixpkgs.nixlore.dev>
In-Reply-To: <45058@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#issuecomment-415114978
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't hang the reviews and merging on this issue, but I'm wondering why the `*.enable` options have `default = true`, but are then enabled in `xserver.nix`, what would break defaulting them to false? (I'm not sure any of the previous conversations are relevant here.)
