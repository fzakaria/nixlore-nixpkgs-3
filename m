From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC cannot print its configuration options
Date: Mon, 03 Oct 2016 16:47:08 +0000
Message-ID: <19151.c251159096@nixpkgs.nixlore.dev>
In-Reply-To: <19151@nixpkgs.nixlore.dev>
References: <19151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19151#issuecomment-251159096
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have a `nukeReferences` [tool](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/nuke-references/default.nix) that does the magic `sed` invocation for us, if that helps.
