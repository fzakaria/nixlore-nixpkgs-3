From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-locales fails to compile and install on a prefixed nix installation.
Date: Sun, 23 Oct 2016 13:07:23 +0000
Message-ID: <15910.c255587596@nixpkgs.nixlore.dev>
In-Reply-To: <15910@nixpkgs.nixlore.dev>
References: <15910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15910#issuecomment-255587596
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this today while performing a `nixos-install` from nix-channel 16.09. Shamelessly changing the file seems to make it continue to the rest of the install process… I have no idea though what I broke.
