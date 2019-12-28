From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc launch fails: Too many open files (regression from 19.09)
Date: Sat, 28 Dec 2019 05:05:38 +0000
Message-ID: <75467.c569386159@nixpkgs.nixlore.dev>
In-Reply-To: <75467@nixpkgs.nixlore.dev>
References: <75467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75467#issuecomment-569386159
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in lxc. This PR https://github.com/lxc/lxc/pull/3109 seems to fix it but there is no release with it yet. Currently I am using a patch and it seems to work properly: https://github.com/plumelo/nixos/blob/master/overlays/lxd/default.nix#L26
