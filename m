From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Fri, 04 Nov 2016 16:51:50 +0000
Message-ID: <20090.c258486106@nixpkgs.nixlore.dev>
In-Reply-To: <20090@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#issuecomment-258486106
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann would you like to open a new PR, or preferably (IMHA) several PRs, so that we can review and test independent changes independently.

Concerning `ptime` two nitpicking remarks: you don’t need to define `ocaml-version` as you can directly refer to `ocaml.version`; the `meta.description` should not end with a dot.
