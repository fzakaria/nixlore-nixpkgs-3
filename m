From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Sun, 27 Dec 2015 00:06:31 +0000
Message-ID: <11798.c167372303@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167372303
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do `nix-store -q --tree` to see what's bringing in the reference to bootstrap-tools
