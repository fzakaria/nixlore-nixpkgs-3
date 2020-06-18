From: "tshakah" <tshakah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell uses hobbled bash in user PATH
Date: Thu, 18 Jun 2020 21:17:17 +0000
Message-ID: <26427.c646310358@nixpkgs.nixlore.dev>
In-Reply-To: <26427@nixpkgs.nixlore.dev>
References: <26427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26427#issuecomment-646310358
X-GitHub-Login: tshakah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this as well whilst building an Elixir release - it is copying in the sandboxed bash path into all the generated files.
