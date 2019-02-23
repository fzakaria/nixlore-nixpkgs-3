From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: another iteration
Date: Sat, 23 Feb 2019 08:38:37 +0000
Message-ID: <56200.c466629745@nixpkgs.nixlore.dev>
In-Reply-To: <56200@nixpkgs.nixlore.dev>
References: <56200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56200#issuecomment-466629745
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: something seems wrong about python packages and their build inputs.  Many of them now fail to find things &ndash; in $PATH or includes or just dependency detection.  Most of [new failures](https://hydra.nixos.org/eval/1506333?filter=x86_64-linux&compare=1506218&full=) seem to be like that.
