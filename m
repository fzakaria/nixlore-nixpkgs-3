From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 2 weeks
Date: Tue, 30 Oct 2018 12:19:27 +0000
Message-ID: <49384.c434278451@nixpkgs.nixlore.dev>
In-Reply-To: <49384@nixpkgs.nixlore.dev>
References: <49384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-434278451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main blocker ATM seems [chromium](https://github.com/NixOS/nixpkgs/issues/49442).  It's even possible that _those_ builds exhaust some resources and consequently fail some nixos tests.  I assume just running a few chromium builds at once on a machine is quite a stress-test.
