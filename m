From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 06:33:04 +0000
Message-ID: <19023.c250083504@nixpkgs.nixlore.dev>
In-Reply-To: <19023@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#issuecomment-250083504
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, will change to 1.4.0 when finished.

On Wed, Sep 28, 2016, 1:50 AM Rushmore Mushambi notifications@github.com
wrote:

> ## _@rushmorem_ commented on this pull request.
> 
> In pkgs/applications/networking/cluster/kubernetes/default.nix
> https://github.com/NixOS/nixpkgs/pull/19023#pullrequestreview-1848038:
> 
> >  stdenv.mkDerivation rec {
> >    name = "kubernetes-${version}";
> > -  version = "1.2.4";
> > -  version = "1.3.5";
> 
> @offlinehacker https://github.com/offlinehacker I don't know if you
> noticed but the latest release is now v1.4.0 (
> https://github.com/kubernetes/kubernetes/releases/tag/v1.4.0).
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19023#pullrequestreview-1848038,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAjvS6IJPgzK8CgtLhmfcK9TGLufvq2uks5quavSgaJpZM4KIRK9
> .
