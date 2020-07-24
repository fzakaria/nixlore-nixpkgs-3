From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.secrets` is undocumented and appears broken
Date: Fri, 24 Jul 2020 23:29:23 +0000
Message-ID: <41608.c663772539@nixpkgs.nixlore.dev>
In-Reply-To: <41608@nixpkgs.nixlore.dev>
References: <41608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41608#issuecomment-663772539
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman can you check whether https://github.com/NixOS/nixpkgs/pull/85418 address your ask?

@grahamc @fpletz - that looks quite serious issue if disk encryption keys end up in both nix store and wide opened boot partition, should this be backported?
