From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: 1.29 -> 1.30
Date: Tue, 19 Dec 2017 13:20:39 +0000
Message-ID: <32824.c352746626@nixpkgs.nixlore.dev>
In-Reply-To: <32824@nixpkgs.nixlore.dev>
References: <32824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32824#issuecomment-352746626
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra understandable. My sense is that it's mostly bugfix, with the only new feature being a `--warnings` command-line option. My motivation for putting it here is that if we're going to put out a Nix 1.12 pointing at a 17.09 stable on Darwin, I'd like it to include a gnutar that can produce cross-platform deterministic tarballs, and this is the first version to include that fix. It also natively includes a CVE patch that we were applying manually and a couple of other fixes, but indeed it does seem to have one new feature. If you still think it's a bad idea, I won't put up a fight.
