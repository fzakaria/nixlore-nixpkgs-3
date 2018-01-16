From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3-3.6.4 could not download from any binary cache
Date: Tue, 16 Jan 2018 03:41:56 +0000
Message-ID: <33852.c357845887@nixpkgs.nixlore.dev>
In-Reply-To: <33852@nixpkgs.nixlore.dev>
References: <33852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33852#issuecomment-357845887
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the nixos-install script uses nix-env but clearly isn't passing the needed variables from invocation to it.  This seems like a good PR.

OTOH, I continue to receive the same error even though the file linked above is now downloading fine.  You can see in the attached image that there are a few files below that also fail to download, so it must be those are continuing to fail.

This makes me question how install must be for anyone serious about this, or if I'm doing anything wrong.  Could it be that unstable really means unusable?  But I was getting some other errors with 17 as well.  Also, TBF seems to be an issue with the Gnome package.
