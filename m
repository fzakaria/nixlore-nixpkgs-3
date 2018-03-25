From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Re-add reverted Nix 2 syntax features
Date: Sun, 25 Mar 2018 13:49:53 +0000
Message-ID: <37693.c375971984@nixpkgs.nixlore.dev>
In-Reply-To: <37693@nixpkgs.nixlore.dev>
References: <37693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37693#issuecomment-375971984
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: `placeholder` usage is totally breaking Nix 1.11 on NixOS 17.09 stable when using the unstable channel (which is not uncommon, either totally or for specific packages), specifically breaking on `gvfs`. That issue is currently blocking a rebuild on my systems.

IMO, Nix 2.0-only expressions should not be merged until 18.03 is released.
