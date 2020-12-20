From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make_ext4fs: init at unstable-2017-05-21
Date: Sun, 20 Dec 2020 12:38:31 +0000
Message-ID: <67744.c748602596@nixpkgs.nixlore.dev>
In-Reply-To: <67744@nixpkgs.nixlore.dev>
References: <67744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67744#issuecomment-748602596
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't think we should ship these patches in-tree, but send them upstream and `fetchurl` from there. They're generically useful, not only to NixOS.

@samueldr can you push them upstream and then update the expression, so this can be merged?
