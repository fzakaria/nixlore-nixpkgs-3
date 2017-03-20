From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb and gdb need to be signed on darwin
Date: Mon, 20 Mar 2017 04:35:18 +0000
Message-ID: <18420.c287677459@nixpkgs.nixlore.dev>
In-Reply-To: <18420@nixpkgs.nixlore.dev>
References: <18420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18420#issuecomment-287677459
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herberteuler Thanks, that's probably good to submit upstream too.

@LnL7's nix-darwin might also have a solution to codesigning and such, using a similar mechanism to the wrappers in NixOS. I'm still not positive that signing can work that way, but it's at least a bit more promising than nothing 😄
