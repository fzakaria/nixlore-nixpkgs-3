From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An Emacs package cannot have more than 17 dependencies
Date: Mon, 23 Mar 2020 19:43:22 +0000
Message-ID: <83230.c602816335@nixpkgs.nixlore.dev>
In-Reply-To: <83230@nixpkgs.nixlore.dev>
References: <83230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83230#issuecomment-602816335
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps some filtering here

https://github.com/NixOS/nixpkgs/blob/353c6c948e0db50cddac8eca4bffe979267b285d/pkgs/build-support/emacs/setup-hook.sh#L1-L15

is necessary. Although this differs from my local nixpkgs checkout and looks like it may already be correct.
