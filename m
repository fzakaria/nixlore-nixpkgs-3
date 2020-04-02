From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: 1.1.0 -> 1.2.0
Date: Thu, 02 Apr 2020 07:53:43 +0000
Message-ID: <84030.r386184662@nixpkgs.nixlore.dev>
In-Reply-To: <84030@nixpkgs.nixlore.dev>
References: <84030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84030#pullrequestreview-386184662
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Compiled and tested on NixOS, my ECC keypair works fine using the shared library with SSH and the database doesn't get corrupted. `tpm2_ptool` works too.

This is not a guarantee that it doesn't corrupt databases, but that can always happen. Making backup's is the user's responsibility.

Seeing as the release notes for this version don't specify anything out of the ordinary, this has my go.

Tagging merger of previous update PR @marsam.

Reviewed-by: lschuermann <lschuermann@users.noreply.github.com>
