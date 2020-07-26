From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Sun, 26 Jul 2020 12:49:01 +0000
Message-ID: <78810.c663983828@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-663983828
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw the pattern proposed by @Mic92 seems to not be affected by the `resolutions` field in `package.yaml`, as `code-server` [contains the field](https://github.com/cdr/code-server/blob/3.4.1/package.json).

So maybe we could avoid https://github.com/moretea/yarn2nix/issues/136 and the large expression size at once?
