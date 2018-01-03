From: "sboosali" <sboosali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gssapiauthentication on git package
Date: Wed, 03 Jan 2018 08:29:18 +0000
Message-ID: <30739.c354958452@nixpkgs.nixlore.dev>
In-Reply-To: <30739@nixpkgs.nixlore.dev>
References: <30739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30739#issuecomment-354958452
X-GitHub-Login: sboosali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get that warning too, after enabling ssh stuff. maybe it's because my git is coming from nix, while ssh isn't? 

```
$ which git
~/.nix-profile/bin/git

$ which ssh
/usr/bin/ssh

```
