From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hakyll package on 20.03 has preview server disabled
Date: Wed, 22 Apr 2020 03:58:48 +0000
Message-ID: <85670.c617534797@nixpkgs.nixlore.dev>
In-Reply-To: <85670@nixpkgs.nixlore.dev>
References: <85670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85670#issuecomment-617534797
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a snippet of the build output of `callHackage "hakyll" "4.13.0.1" {}`:
```
Configuring hakyll-4.13.0.1...
Flags chosen: buildwebsite=False, checkexternal=True, previewserver=False,
usepandoc=True, watchserver=True
```

I don't understand why the `previewServer=False` flag is being set though. Still investigating.
