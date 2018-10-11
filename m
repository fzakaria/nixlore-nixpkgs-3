From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove camlp5 transitional
Date: Thu, 11 Oct 2018 07:21:35 +0000
Message-ID: <48159.c428848470@nixpkgs.nixlore.dev>
In-Reply-To: <48159@nixpkgs.nixlore.dev>
References: <48159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48159#issuecomment-428848470
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. Yes, if you want to change a dependency for all libraries and not just the current package, then `ocamlPackages` as an argument might be easier. I did not thought about that.
