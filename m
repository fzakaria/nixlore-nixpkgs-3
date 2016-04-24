From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild will not switch to new configuration (possibly gummiboot-related)
Date: Sun, 24 Apr 2016 19:43:20 +0000
Message-ID: <14902.c214026615@nixpkgs.nixlore.dev>
In-Reply-To: <14902@nixpkgs.nixlore.dev>
References: <14902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14902#issuecomment-214026615
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after rebuilding against staging, I am still getting the error with `nix-daemon`. The service file simply has no `ExecStart` or `ExecStop` and systemd can therefore not run anything.
Is that an issue along the same lines as this or should I open a new one for it?
