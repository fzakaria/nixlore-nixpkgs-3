From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: Add support for USB redirection
Date: Mon, 07 Jan 2019 16:54:01 +0000
Message-ID: <53202.c452002135@nixpkgs.nixlore.dev>
In-Reply-To: <53202@nixpkgs.nixlore.dev>
References: <53202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53202#issuecomment-452002135
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I'm doing something wrong, but it reports 154.82 MB for both closures. I ran `nix-build -I nixpkgs=/path/to/nixpkgs -I nixpkgs-overlays=/ '<nixpkgs>' -A freerdp && nix path-info -S ./result`. Is there something wrong with that?
