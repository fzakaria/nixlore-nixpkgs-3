From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: disable CoreFoundation in bundled gettext on darwin
Date: Fri, 01 Jan 2027 15:58:59 +0000
Message-ID: <565511.rc5117464932@nixpkgs.nixlore.dev>
In-Reply-To: <565511.rc5113680143@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev> <565511.rc5113680143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#discussion_r5117464932
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix

Interesting. I wonder how Hydra handles locale, I was unable to reproduce on my machine but I noticed those failed Hydra builds for quite some time now. Most recent one, that just failed with the same mysterious segfault: https://hydra.nixos.org/build/359620884/log
