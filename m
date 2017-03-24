From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsMacport: name change and description
Date: Fri, 24 Mar 2017 21:35:38 +0000
Message-ID: <24303.c289148806@nixpkgs.nixlore.dev>
In-Reply-To: <24303@nixpkgs.nixlore.dev>
References: <24303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24303#issuecomment-289148806
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question actually, I can't test it, but based on the [nix source](https://github.com/NixOS/nix/blob/master/src/nix-env/nix-env.cc#L537) I suspect not. The naming scheme isn't really compatible with our version detection (first "-"-separated section with a number at the beginning marks the beginning of the version part). So maybe we should change the naming scheme to emacs-mac-25.1-6.1. If somebody decides that to be preferable I'll change the PR.
