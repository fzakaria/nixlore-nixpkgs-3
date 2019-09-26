From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD segmentation fault
Date: Thu, 26 Sep 2019 09:10:31 +0000
Message-ID: <42790.c535414338@nixpkgs.nixlore.dev>
In-Reply-To: <42790@nixpkgs.nixlore.dev>
References: <42790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42790#issuecomment-535414338
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I can't reproduce this on either unstable or the release branch.  Do you maybe have any qt plugins installed?  Can you post the output of `nix-env -q`?  What is your graphics card, does `glxgears` work?
