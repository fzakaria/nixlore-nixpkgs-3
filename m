From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Fri, 26 Oct 2018 22:36:53 +0000
Message-ID: <26520.c433561263@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#issuecomment-433561263
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If people have a hard time knowing that they can just use `systemd.*` directly to customize these options, then we should make better documentation for it. We shouldn't add duplicate options for increased visibility, this only increases evaluation time for no reason.
