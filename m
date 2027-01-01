From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Fri, 01 Jan 2027 00:14:30 +0000
Message-ID: <565511.rc5113680143@nixpkgs.nixlore.dev>
In-Reply-To: <565511.patch.2d2bc0195d42@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev> <565511.patch.2d2bc0195d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#discussion_r5113680143
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101001430.vvlpXOZ_Hig58lU1VNbeABG6JZYUCuYiFByYU6hpXBc@z>

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix

Makes sense. Can you add links to gettext and bash bug reports so that we can later follow up and remove this hack?
