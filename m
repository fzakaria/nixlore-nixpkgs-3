From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Mon, 04 Jul 2016 07:49:57 +0000
Message-ID: <16654.c230227086@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-230227086
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be merged with the setuid wrapper so that we don't have to maintain two very similar programs, and bloat `$PATH` with yet another directory. Capabilities could be specified as an attribute in `security.setuidOwners` (which should probably be renamed).
