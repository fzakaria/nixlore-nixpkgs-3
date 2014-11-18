From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update aliceml to use git version of Alice ML
Date: Tue, 18 Nov 2014 03:34:53 +0000
Message-ID: <5013.c63417977@nixpkgs.nixlore.dev>
In-Reply-To: <5013@nixpkgs.nixlore.dev>
References: <5013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5013#issuecomment-63417977
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a chroot build of aliceml with:

```
nix-build --option build-use-chroot true
```

and it built fine, no errors. Any thoughts what could be causing the issue? What can I do to closely reproduce the build to get the same failure?
