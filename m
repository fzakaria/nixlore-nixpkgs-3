From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild will not switch to new configuration (possibly gummiboot-related)
Date: Sat, 23 Apr 2016 16:59:41 +0000
Message-ID: <14902.c213785196@nixpkgs.nixlore.dev>
In-Reply-To: <14902@nixpkgs.nixlore.dev>
References: <14902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14902#issuecomment-213785196
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `.out` to the nix package definition does seem to fix the issue.
The fact that `nix-daemon` will not start has to do with the dbus issues, I assume?
