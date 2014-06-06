From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Include xclip in the PATH for pass
Date: Fri, 06 Jun 2014 23:57:05 +0000
Message-ID: <2840.c45395080@nixpkgs.nixlore.dev>
In-Reply-To: <2840@nixpkgs.nixlore.dev>
References: <2840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2840#issuecomment-45395080
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just put xclip behind a flag, using the `emacs` derivation as a model.  If there's a better model, I'm happy to revise.

I don't feel that strongly about which is the default.  I don't think we need both on hydra, since `pass` is a shell script, so it doesn't take any time to build locally, and the PATH setting shouldn't affect the success of the build.
