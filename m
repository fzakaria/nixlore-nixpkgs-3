From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkForce on environment.etc.*.source does not have "forcing" effect
Date: Wed, 04 Feb 2015 23:20:09 +0000
Message-ID: <6161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6161
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(@nbp, here is the issue/reminder you asked for.)

From the nix-dev mailing list (http://lists.science.uu.nl/pipermail/nix-dev/2015-February/016039.html):

@bjornfor wrote:

> @nbp wrote:
> 
> > The following should work:
> > 
> >   environment.etc."ssl/certs/ca-bundle.crt".source = lib.mkForce ...;
> 
> Unfortunately it does not. That also results in "mismatched duplicate
> entry ..." error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6161
