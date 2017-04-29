From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Sat, 29 Apr 2017 04:27:16 +0000
Message-ID: <25304.c298146307@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298146307
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `hydra-eval-jobs` per @cleverca22's suggestion and I think I've fixed all remaining issues, so I switched `checkMeta` to `true` by default. Please let me know or switch to `false` if you object, but I'd rather sneak it in before others break more stuff.
