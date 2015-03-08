From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [new] tuxguitar derivation
Date: Sun, 08 Mar 2015 10:35:42 +0000
Message-ID: <6697.c77742678@nixpkgs.nixlore.dev>
In-Reply-To: <6697@nixpkgs.nixlore.dev>
References: <6697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6697#issuecomment-77742678
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't know what to do to make the build time drop below 50 minutes.

As I see ci-travis tries to rebuild azureus (which must be dependent on the graphic library swt), I tried to build it and launch it locally to make sure this did not break.

It's ok and runs.

From nixpkgs folder:

``` sh
nix-build -A azureus
./result/bin/azureus
```

![screenshot_2015-03-08_11-33-13](https://cloud.githubusercontent.com/assets/718812/6545425/efb6e398-c586-11e4-86f1-073f59bec461.png)

Cheers,
