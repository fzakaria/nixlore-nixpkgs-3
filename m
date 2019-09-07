From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Luarocks nix bump
Date: Sat, 07 Sep 2019 12:58:30 +0000
Message-ID: <68258.c529106026@nixpkgs.nixlore.dev>
In-Reply-To: <68258@nixpkgs.nixlore.dev>
References: <68258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68258#issuecomment-529106026
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto the way parallel is set up, it should still output all the stdout/stderr for the called function, but it will do so in the order that the calls are made, so you may need to scrollback a bit to find the output for the failing call.
