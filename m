From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found requirements aren't documented
Date: Thu, 17 Mar 2016 07:39:32 +0000
Message-ID: <12044.c197741470@nixpkgs.nixlore.dev>
In-Reply-To: <12044@nixpkgs.nixlore.dev>
References: <12044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12044#issuecomment-197741470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can't be created locally. It should be contained in the downloaded `nixexprs.tar.xz`, but I see it isn't anymore. https://github.com/NixOS/nixos-channel-scripts/commit/f7beae78ebde1d984248ff62a160b3f0168948be#diff-682bf482f6dd273f1c3c49afd99b4660R122
