From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat-matrix: no module named Logbook
Date: Sat, 09 Jan 2021 03:45:41 +0000
Message-ID: <79646.c757089585@nixpkgs.nixlore.dev>
In-Reply-To: <79646@nixpkgs.nixlore.dev>
References: <79646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79646#issuecomment-757089585
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how you are configuring your nix system. You need to use the nix expression language to create an override, this is nix, not python. I recommend you read the nixos manual to understand how derivations work, and then once you understand how overriding a package works you will understand what I pasted above.
