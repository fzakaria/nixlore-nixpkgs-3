From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: disable CoreFoundation in bundled gettext on darwin
Date: Fri, 01 Jan 2027 18:06:55 +0000
Message-ID: <565511.rc5118111875@nixpkgs.nixlore.dev>
In-Reply-To: <565511.rc5113680143@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev> <565511.rc5113680143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#discussion_r5118111875
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix

It depends on the locale. The author uses en_FI which is unsupported by macOS. For en_US, it works fine.
