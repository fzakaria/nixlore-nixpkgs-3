From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Zotero 5 standalone client
Date: Wed, 21 Feb 2018 18:41:18 +0000
Message-ID: <31479.c367427544@nixpkgs.nixlore.dev>
In-Reply-To: <31479@nixpkgs.nixlore.dev>
References: <31479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31479#issuecomment-367427544
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to open PDFs with Okular from Zotero. I get the following error:
```
This application failed to start because it could not find or load the Qt platform plugin "xcb" in "".

Reinstalling the application may fix this problem.
```

When opening the PDF and choosing an app for opening the file, I choose `/run/current-system/sw/bin/okular` (because `which okular` points there). Any ideas? I guess it could be fixed by installing Okular to my home directory with nix-env but I wouldn't want to do that.
