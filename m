From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump virt-viewer to 0.6.0, from the 2009 0.2.0 version
Date: Wed, 14 May 2014 20:30:47 +0000
Message-ID: <2596.c43133318@nixpkgs.nixlore.dev>
In-Reply-To: <2596@nixpkgs.nixlore.dev>
References: <2596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2596#issuecomment-43133318
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and runs.

Notes regarding testing: I first tested it against a new Ubuntu VM with SPICE/QXL graphics. It showed a pop-up error dialog that said "Unknown graphic type for the guest ubuntusaucy" (the current/old virt-viewer also does that). Testing against a VM with "older" graphics system (VNC + Cirrus graphics) worked just fine.

Pushed to master in 2ce516225293b3cdd67ab8bafed5d9a0ff81a3b1. Thanks!
