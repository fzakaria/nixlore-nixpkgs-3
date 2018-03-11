From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Sun, 11 Mar 2018 23:11:28 +0000
Message-ID: <35334.c372158436@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#issuecomment-372158436
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I finally added the yarn.lock and generated yarn.nix to this PR.
I doubt it'll be merged due to the size of over 11k lines, but it should provide some nice food for thought about how we can handle cases like this.

I think this is a really good example to show that for some derivations, import-from-derivation (IFD) can be very valuable. I'm not sure what needs to be done to make this an option though.

If this is not merged you can still get it from my nixpkgs fork, I'll keep the branch around, but probably won't be using Patchwork much myself, so don't expect frequent updates.
