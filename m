From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl 5.24.1 fails to build on linux on staging
Date: Thu, 04 May 2017 16:52:23 +0000
Message-ID: <25500.c299244488@nixpkgs.nixlore.dev>
In-Reply-To: <25500@nixpkgs.nixlore.dev>
References: <25500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25500#issuecomment-299244488
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, it indeed builds. Check http://hydra.nixos.org/eval/1356007?filter=perl&compare=1355720, and look at the "Still failing jobs" tab and "Still succeeding jobs" tab. `perl524.x86_64-linux` is in the failing tab and `perl.x86_64-linux` in the succeeding while `perl` points to `perl524`.
