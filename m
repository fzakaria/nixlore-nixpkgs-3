From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: Provide package with plugins
Date: Mon, 02 Apr 2018 10:04:23 +0000
Message-ID: <38313.c377899373@nixpkgs.nixlore.dev>
In-Reply-To: <38313@nixpkgs.nixlore.dev>
References: <38313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38313#issuecomment-377899373
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting attribute name `dwarf-fortress-packages.hacked` is arguably not ideal. Suggestions welcome.

There could also be a point made that one should just `dwarf-fortress-packages.dwarf-fortress.override { enableDFHack = true; }` instead, but I think this is convenient and adds little overhead. Also, using overrides like this is non-obvious, at least to me.
