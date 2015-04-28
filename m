From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel hasn't updated in over 2 weeks
Date: Tue, 28 Apr 2015 09:53:51 +0000
Message-ID: <7589.c96995385@nixpkgs.nixlore.dev>
In-Reply-To: <7589@nixpkgs.nixlore.dev>
References: <7589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7589#issuecomment-96995385
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that seems to be caused by de0f122b016c, as Hydra claims to miss `lib.tests`, but I don't yet see what's the problem in there.
