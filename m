From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droid-juicer: init at 0.4.3
Date: Thu, 17 Dec 2026 15:57:36 +0000
Message-ID: <603632.c7811879396@nixpkgs.nixlore.dev>
In-Reply-To: <603632@nixpkgs.nixlore.dev>
References: <603632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603632#issuecomment-7811879396
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217155736.M6UqCjwg7QoeaMO-gupF0wQNMRprRTkJxeDxcQpT18Q@z>

Doesn’t seem to work. At runtime it attempts to create files in the `$out` path the firmware package in the Nix store; because `/sys/module/firmware_class/parameters/path` points there.
