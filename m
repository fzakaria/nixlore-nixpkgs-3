From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem: tarballs.nixos.org is too helpful
Date: Sun, 09 Sep 2018 18:19:34 +0000
Message-ID: <46432.c419734601@nixpkgs.nixlore.dev>
In-Reply-To: <46432@nixpkgs.nixlore.dev>
References: <46432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46432#issuecomment-419734601
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You seem to be the describing exactly the desired operation of the fixed output hash and the intended purpose of tarballs.nixos.org

If the hash were available locally, we would not even ask tarballs.nixos.org but just conclude that we already *have* that `src`, so fetching must be a no-op.
