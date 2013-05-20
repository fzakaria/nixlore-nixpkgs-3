From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow untrusted certs for fixed-output derivations
Date: Mon, 20 May 2013 19:18:35 +0000
Message-ID: <540.c18166597@nixpkgs.nixlore.dev>
In-Reply-To: <540@nixpkgs.nixlore.dev>
References: <540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540#issuecomment-18166597
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sha256 provides very good security (IMO better than checking server certificate). And we've got bigger holes elsewhere, e.g. we usually don't obtain the hashes by a secure way (and often signed hashes aren't even provided).
