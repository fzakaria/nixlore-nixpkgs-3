From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Wed, 16 Nov 2016 21:02:27 +0000
Message-ID: <20471.c261070637@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-261070637
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't get nixos-install fetching lots of files like:

```
*** Copying ‘/nix/store/n2mzj8h0rjp39di41jf762nzjhq6r4w2-libunwind-1.1’ from ‘/tmp/root/nix/store/n2mzj8h0rjp39d
i41jf762nzjhq6r4w2-libunwind-1.1’

fetching path ‘/nix/store/kkqf5mx287fxlsvxm2g8ys0wkfrbwgs1-libxcb-1.12’...

```

I'm on master branch.

I'll double check on release-16.09
