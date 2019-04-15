From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.0-rc3 -> 2019-04-01
Date: Mon, 15 Apr 2019 21:19:57 +0000
Message-ID: <58795.c483423314@nixpkgs.nixlore.dev>
In-Reply-To: <58795@nixpkgs.nixlore.dev>
References: <58795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58795#issuecomment-483423314
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is zfsUnstable, but I fear that many people switched to it when it was an `0.8.0-rc*` for encryption, and now they will have no choice but either:

@grahamc I on the other hand was surprised to see that `zfsUnstable` was no longer pointing at some random commit off master but rather an `rc` version.
I think it's a good change to use `rc` rather than just picking a commit of master and going with it but I would .

If we do want to always pick `rc` versions I'd like a name change from `zfsUnstable` to `zfsNext` (or something similar) since "unstable" usually has the connotation to be a master commit in other packages (and even the NixOS unstable channel).
