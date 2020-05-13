From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: add wrapper
Date: Wed, 13 May 2020 00:44:49 +0000
Message-ID: <87659.c627675936@nixpkgs.nixlore.dev>
In-Reply-To: <87659@nixpkgs.nixlore.dev>
References: <87659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87659#issuecomment-627675936
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could actually build a `storage.conf` file with the path of the `fuse-overlay` binary and make this file the default one at build time.

If we change the default path to this file at build time will it still read from `/etc/containers/storage.conf` as well?
