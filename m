From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to fix substitute stdenv command in setup.sh?
Date: Tue, 28 Mar 2017 20:00:01 +0000
Message-ID: <24372.c289886636@nixpkgs.nixlore.dev>
In-Reply-To: <24372@nixpkgs.nixlore.dev>
References: <24372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24372#issuecomment-289886636
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig: how would (1) using `sed` fix the "sequential issue"?  I'd think you would do it via multiple `s` commands and those are processed sequentially on each line.  Have I missed something?  EDIT: this probably applies to (2) and (3) as well.
