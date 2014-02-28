From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-defined cgroups in NixOS
Date: Fri, 28 Feb 2014 16:41:00 +0000
Message-ID: <1854.c36369353@nixpkgs.nixlore.dev>
In-Reply-To: <1854@nixpkgs.nixlore.dev>
References: <1854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1854#issuecomment-36369353
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a module for this, but I removed it back in 390f5f7376cad5551f99963bfca1159712e81501. Given that systemd is moving to complete ownership of cgroups, cgrulesengd is unlikely to come back.

See also http://nixos.org/nixos/manual/#idm139976393416224.
