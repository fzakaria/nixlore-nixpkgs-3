From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: fix allow alternative nixos paths
Date: Sun, 07 Aug 2016 03:19:32 +0000
Message-ID: <15967.c238060940@nixpkgs.nixlore.dev>
In-Reply-To: <15967@nixpkgs.nixlore.dev>
References: <15967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15967#issuecomment-238060940
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env does obey the search path when it encounters a `<search>` but by default, it loads directly from the channel and never tries to search for things
