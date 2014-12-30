From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableParallelBuilding should be enabled by default
Date: Tue, 30 Dec 2014 09:14:55 +0000
Message-ID: <5489.c68340964@nixpkgs.nixlore.dev>
In-Reply-To: <5489@nixpkgs.nixlore.dev>
References: <5489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5489#issuecomment-68340964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c: I agree that the very first step, if any at all, has to be to change the default of `nix.buildCores` from 1 to 0. (Currently there's no make-level parallelism by default on a new system.) IIRC there were very painful discussion about these things (years ago).
