From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Thu, 23 Nov 2017 18:29:44 +0000
Message-ID: <31982.c346679852@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#issuecomment-346679852
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So cargo-vendor is supposed to support git dependencies now. I have https://github.com/zimbatm/nixpkgs/tree/alacritty-git-deps to demonstrate the concept but there is some complication. For some reason it still needs a registry:
> error: no source URL specified for `source.https://github.com/jwilm/libfontconfig`, need either `registry` or `local-registry` defined

/cc @Mic92
