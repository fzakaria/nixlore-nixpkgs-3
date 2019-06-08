From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bloop: 1.2.5 -> 1.3.2
Date: Sat, 08 Jun 2019 16:45:14 +0000
Message-ID: <62812.c500139419@nixpkgs.nixlore.dev>
In-Reply-To: <62812@nixpkgs.nixlore.dev>
References: <62812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62812#issuecomment-500139419
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update it on my side as well, and I have obtained some different sha values... 

For example, to get the `nailgunCommit`, I got `7dfdad8c` from https://github.com/scalacenter/bloop/releases/download/v1.3.0/install.py

Maybe it has changed since?

The sha256 for `client` should change as well, I get `0bchc59dmdxqg5vpdsnhagw0374jr19xg4l5rydcp5ljvv2dp6d4`. 

For `zshCompletion`, I get `09qq5888vaqlqan2jbs2qajz2c3ff13zj8r0x2pcxsqmvlqr02hp`.

Caveat: I'm not very advanced in Nix, so may I miss something... 

PS. Thank you @Tomahna for adding bloop, very useful!
