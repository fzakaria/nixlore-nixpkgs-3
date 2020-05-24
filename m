From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitlab: escape rev to support "+" in it
Date: Sun, 24 May 2020 20:27:35 +0000
Message-ID: <88810.c633293537@nixpkgs.nixlore.dev>
In-Reply-To: <88810@nixpkgs.nixlore.dev>
References: <88810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88810#issuecomment-633293537
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright - I pushed a new version escaping the `+` in a rev, which seems to work, too.

There's no urlencode function in nix or `<nixpkgs/lib>`, so I only escaped `+` for now.
