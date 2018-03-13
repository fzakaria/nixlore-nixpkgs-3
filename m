From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Tue, 13 Mar 2018 12:28:59 +0000
Message-ID: <17126.c372648550@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-372648550
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am new to nixos (just few months, but using it as main system now), and this is how to search for unfree packages:

`nix-env -qaP --arg config '{ allowUnfree = true; }' | grep <package_name>`

This shows all occurrences and lists packages in all accessible channels.
