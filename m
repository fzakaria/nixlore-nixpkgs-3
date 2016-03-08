From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: Fix tarball hash.
Date: Tue, 08 Mar 2016 13:56:12 +0000
Message-ID: <13752.c193793795@nixpkgs.nixlore.dev>
In-Reply-To: <13752@nixpkgs.nixlore.dev>
References: <13752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13752#issuecomment-193793795
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we sure spark 1.6.0 ever built? If I'm reading hydra correctly, spark has been broken since the update.
Seeing as fetchzip considers the checksum of the contents of the archive, I don't think using the checksum of the archive itself would ever work.
