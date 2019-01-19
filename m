From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-browser-integration does not work with Firefox
Date: Sat, 19 Jan 2019 17:46:17 +0000
Message-ID: <51020.c455800332@nixpkgs.nixlore.dev>
In-Reply-To: <51020@nixpkgs.nixlore.dev>
References: <51020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51020#issuecomment-455800332
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the portal important? For what are you using it?
https://github.com/bkchr/nixos-config/blob/master/system-with-gui-configuration.nix this is my configuration.
Maybe you need to use `firefox` and not `firefox-bin`. I think the `firefox` derivation is doing more than `firefox-bin`, aka wrapping some further stuff.
