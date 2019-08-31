From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] google-compute-config.nix: fix comments, update google-*.service units, fix paths in gce
Date: Sat, 31 Aug 2019 22:15:08 +0000
Message-ID: <67848.c526869080@nixpkgs.nixlore.dev>
In-Reply-To: <67848@nixpkgs.nixlore.dev>
References: <67848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67848#issuecomment-526869080
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this by successfully booting a new GCP instance based on this config.

The services still boot up. There's some missing shebangs in some scripts (which were before too, will update the google-compute-engine accordingly.
