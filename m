From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs not starting
Date: Sat, 04 Nov 2017 14:27:10 +0000
Message-ID: <31084.c341900901@nixpkgs.nixlore.dev>
In-Reply-To: <31084@nixpkgs.nixlore.dev>
References: <31084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31084#issuecomment-341900901
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running the repo-migration tool `ipfs-5-to-6` (the repo was at version 6 at this time already, as far as I could tell) and `chown ipfs:ipfs` the `config` and `datastore_spec` files, the daemon successfully started.

I guess this can be closed now.
