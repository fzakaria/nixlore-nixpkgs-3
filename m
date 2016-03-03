From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Thu, 03 Mar 2016 23:08:09 +0000
Message-ID: <12962.c192011199@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-192011199
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an off-the-wall suggestion---could this be a version mismatch?  That is, could he be picking up the melpa version of magit, but the emacs-packages version of one of its subpackages?

@peti, if you `M-x package-list-packages`, do all the magit-related packages seem to have consistent versions?
