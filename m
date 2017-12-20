From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 02:08:20 +0000
Message-ID: <32866.c352943953@nixpkgs.nixlore.dev>
In-Reply-To: <32866@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#issuecomment-352943953
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remark: I reverted from the last unstable release to the last stable release. The sha256 for fetchFromGithub did not need to change. Is that expected?

If you already have something with a certain hash in your nix store, the URL will not get downloaded. You can try using `update-source-version orca 3.26.0` or just change a single letter in the hash and try to rebuild.
