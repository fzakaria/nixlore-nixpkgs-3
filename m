From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: use python3 if possible
Date: Sun, 19 Apr 2020 15:26:11 +0000
Message-ID: <84599.c616162045@nixpkgs.nixlore.dev>
In-Reply-To: <84599@nixpkgs.nixlore.dev>
References: <84599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84599#issuecomment-616162045
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't you use:

```nix
    programs.npm.package = pkgs.nodejs_latest;
```

?

> This is inconvenient, especially if i don't want to have npm in my nodePackages at all.

I'm not sure I understand what kind of ability does the current module is missing. If you feel there are missing attributes to some of the `nodePackages`* attribute sets, then please fix it in a different PR. This one is merged & done. I'm afraid I don't have the necessary time to do apply your suggestions my self or review them once made. Then please don't try to request my review :pray: . Thanks.
