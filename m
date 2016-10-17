From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh ssh_exchange_identification
Date: Mon, 17 Oct 2016 05:08:52 +0000
Message-ID: <19589.c254113711@nixpkgs.nixlore.dev>
In-Reply-To: <19589@nixpkgs.nixlore.dev>
References: <19589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19589#issuecomment-254113711
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening because of https://github.com/NixOS/nixpkgs/blob/cd673d3c260558678b8bf7b60feec4a19d762b2d/nixos/modules/services/networking/ssh/sshd.nix#L262

I'll create a PR with a fix tomorrow.
