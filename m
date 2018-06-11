From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Mon, 11 Jun 2018 20:31:16 +0000
Message-ID: <29441.c396376881@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-396376881
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworked the thing to resolve the input echo issue (turned out to be super-easy). I also added syntax checks to stage-1 build and checked that my Yubikey changes pass it. And tested booting, still works flawlessly for me.

I think this can now be merged, especially since I'm absolutely sure nobody uses that Yubikey code anyway because it is broken on master (see commit messages), hence unmarking this as [WIP].
