From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 18:21:21 +0000
Message-ID: <19470.c253295382@nixpkgs.nixlore.dev>
In-Reply-To: <19470@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#issuecomment-253295382
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My d8a0307a5d36551c641578a3bf1a7d29103df511 build isn't finished, but it has already produced the same `guile` artifact as you did:

```
 ls /nix/store/nadp39ckpikcwi2215lzya9cwg5kr5p3-guile-2.0.12/
bin/         include/     lib/         nix-support/ share/
```

However, I'm quite confused why my attempts to merge this PR into a34ec1517fc76dca1d3aa1cd3f04a04ef4109753 and da36847d925058fd86f027b64cc712c57be11ad8 didn't work, seeing as there are no changes to `guile` between these commits.

(edit: ahh, ok, thanks for the link to dfc94720b88e7f2358fb08aae47881a00546dd94)

(edit2: sorry for the distraction!)
