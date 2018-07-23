From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openssl in coreutils makes *sum programs much faster (RFC)
Date: Mon, 23 Jul 2018 09:42:28 +0000
Message-ID: <43983.c407000484@nixpkgs.nixlore.dev>
In-Reply-To: <43983@nixpkgs.nixlore.dev>
References: <43983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43983#issuecomment-407000484
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds about 3 MiB to the coreutils closure size. However, given that openssl is a pretty ubiquitous dependency anyway, that's probably not a big deal.
