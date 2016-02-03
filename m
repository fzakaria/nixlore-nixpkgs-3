From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of chromium-source
Date: Wed, 03 Feb 2016 13:20:55 +0000
Message-ID: <12794.c179224936@nixpkgs.nixlore.dev>
In-Reply-To: <12794@nixpkgs.nixlore.dev>
References: <12794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12794#issuecomment-179224936
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `chromium-source` derivation could create a (compressed) tarball. That would help a lot since then Hydra won't have to do a huge amount of random access I/O reading/writing lots of small files.
