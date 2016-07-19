From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-hangouts: init at hg-2016-07-17
Date: Tue, 19 Jul 2016 14:46:32 +0000
Message-ID: <17032.c233656103@nixpkgs.nixlore.dev>
In-Reply-To: <17032@nixpkgs.nixlore.dev>
References: <17032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17032#issuecomment-233656103
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

License looks good. I compiled it locally. Not exactly sure how to use it, but this package seems to be fine.

---

Reviewed 2 of 2 files at r1.
Review status: all files reviewed at latest revision, 1 unresolved discussion.

---

_[pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-hangouts/default.nix, line 5 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/17032#-KN2axKYFErrzxx0mxNh:-KN2axKYFErrzxx0mxNi:-67792282) ([raw file](https://github.com/nixos/nixpkgs/blob/73c08e4c3c77ab5a489b05d3e8e53dd783caeea7/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-hangouts/default.nix#L5)):_

> ``` Nix
> stdenv.mkDerivation rec {
>   name = "purple-hangouts-${version}";
>   version = "hg-2016-07-17";
> ```
I think the version should be just 2016-07-17, and remove the `hg` prefix.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17032#-:-KN2aequIBuVmkfpLNKJ:1481893353)_
