From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Fri, 03 May 2019 16:40:44 +0000
Message-ID: <40165.c489161265@nixpkgs.nixlore.dev>
In-Reply-To: <40165@nixpkgs.nixlore.dev>
References: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-489161265
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this warning on fresh NixOS 19.03 install, without any configs touched. [@cumber 's comment](https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-396429867) (i.e., `nix-channel --update`) solved it.
