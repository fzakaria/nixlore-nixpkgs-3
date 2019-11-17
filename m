From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos/ceph: port tests to python
Date: Sun, 17 Nov 2019 13:48:49 +0000
Message-ID: <73190.c554747452@nixpkgs.nixlore.dev>
In-Reply-To: <73190@nixpkgs.nixlore.dev>
References: <73190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73190#issuecomment-554747452
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc @lejonet after some investigation, it turns out the python test driver doesn't properly handle `emptyDiskImages`. I opened https://github.com/NixOS/nixpkgs/issues/73559 to track this.
