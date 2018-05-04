From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package dmd is broken
Date: Fri, 04 May 2018 13:10:25 +0000
Message-ID: <39951.c386596444@nixpkgs.nixlore.dev>
In-Reply-To: <39951@nixpkgs.nixlore.dev>
References: <39951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39951#issuecomment-386596444
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is not reproducible on hydra. See https://hydra.nixos.org/eval/1453850?filter=dmd&compare=1453744&full= for example.
The build of dmd 2.079.0 was successful on branch 18.03.
Are you trying to build it on your machine?
What has changed on your branch? Is there a more verbose error message?
