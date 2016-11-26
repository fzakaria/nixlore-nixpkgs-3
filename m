From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsec: Switch to paxctl-ng.
Date: Sat, 26 Nov 2016 10:47:07 +0000
Message-ID: <20729.c263056731@nixpkgs.nixlore.dev>
In-Reply-To: <20729@nixpkgs.nixlore.dev>
References: <20729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20729#issuecomment-263056731
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For use with Nix, ELF header markings are the only reliable way of doing this. There's no provision for transmitting xattrs via nar, as far as I can tell. What is more, the fact that xattrs are even permitted in the store is considered an oversight iirc.
