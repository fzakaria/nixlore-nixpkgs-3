From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for `nix-build` to have a flag that disables the `checkPhase`.
Date: Tue, 26 Mar 2019 04:50:16 +0000
Message-ID: <55425.c476474548@nixpkgs.nixlore.dev>
In-Reply-To: <55425@nixpkgs.nixlore.dev>
References: <55425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55425#issuecomment-476474548
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh So I see that `requiredSystemFeatures` can be used in conjunction with `system-features` of the `nix.conf`. This basically allows us to state that a derivation can only run on a system with given set of features. Are these features just arbitrary strings? Is there a way to say `nvidia` and for something to actually check if an NVIDIA GPU exists? Or is that something I need to code into the `configuration.nix` by checking for the existence of `/dev/nvidiactl`?
