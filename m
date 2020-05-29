From: "solomon-b" <solomon-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to start: `glXChooseVisual failed`
Date: Fri, 29 May 2020 04:36:48 +0000
Message-ID: <88092.c635753734@nixpkgs.nixlore.dev>
In-Reply-To: <88092@nixpkgs.nixlore.dev>
References: <88092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88092#issuecomment-635753734
X-GitHub-Login: solomon-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caaaaaa what do you mean removing and reinstalling worked?

I tried to install it via `nix-env` and got this same error. I removed it with `nix-env -e steam` and then collected the garbage: `sudo nix-collect-garbage -d`. I'm still getting the same error when i reinstall.
