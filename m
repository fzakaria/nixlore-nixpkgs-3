From: "putztzu" <putztzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install: "error: the group `nixbld' specified in `build-users-group' does not exist"
Date: Mon, 02 Mar 2015 01:08:07 +0000
Message-ID: <5494.c76645224@nixpkgs.nixlore.dev>
In-Reply-To: <5494@nixpkgs.nixlore.dev>
References: <5494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5494#issuecomment-76645224
X-GitHub-Login: putztzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem still exists today, using the curl command suggested by "Get NixOS" on the default website page(exists on other pages as well). Installing on a default openSUSE 13.2 text-only(no Desktop) machine. Now fails because no build-users group exists and no build users so previous solution still fails. The issue is probably supposed to be addressed in the NixOS User Manual under section 6.2 "Setting up the build users" but the code snippet that is supposed to add 10 build users does not work on an openSUSE. I could probably tear apart the code and add the Users myself, but it's more trouble than it's worth for me for simply previewing. Will download the Minimal Install LiveCD instead.
