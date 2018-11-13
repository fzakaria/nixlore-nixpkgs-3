From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Tue, 13 Nov 2018 01:06:36 +0000
Message-ID: <49807.c438089408@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-438089408
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl I am not very knowledgeable on how to properly do this. Could you give some further advice?

I can only mention that there is some info on hooks in the nixpkgs manual https://nixos.org/nixpkgs/manual/#ssec-setup-hooks . If you have any specific problems with using `setupHook` feel free to create an issue.

Having said that, I think it would be fine to limit the scope of this PR to just adding the new packages. Your solution with setting `JUPYTER_PATH` in the `shellHook` should work, though it does require to have a `shell.nix`.
