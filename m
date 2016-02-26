From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: fix hidden dependency on ul(1) on Linux
Date: Fri, 26 Feb 2016 23:25:39 +0000
Message-ID: <13368.c189524362@nixpkgs.nixlore.dev>
In-Reply-To: <13368@nixpkgs.nixlore.dev>
References: <13368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13368#issuecomment-189524362
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm It's used internally to print help messages for fish builtins. Compare `__fish_print_help echo` and `echo -h`.
