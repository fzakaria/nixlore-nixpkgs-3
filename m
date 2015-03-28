From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename ccgo back to gccgo
Date: Sat, 28 Mar 2015 01:46:42 +0000
Message-ID: <7038.c87140937@nixpkgs.nixlore.dev>
In-Reply-To: <7038@nixpkgs.nixlore.dev>
References: <7038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7038#issuecomment-87140937
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin  possible compilers should depend on cc-wrapper, and call something like wrapCompiler from it.
