From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove hostname checking to allow more options than are built in.
Date: Wed, 01 Jan 2014 14:16:29 +0000
Message-ID: <1417.c31423515@nixpkgs.nixlore.dev>
In-Reply-To: <1417@nixpkgs.nixlore.dev>
References: <1417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1417#issuecomment-31423515
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same reservations about this patch that I've also expressed in https://github.com/NixOS/nixpkgs/pull/1436. Users of Nix expect the software distributed via Nixpkgs to be (more or less) identical to the software distributed by the author. I would very much prefer this patch to live in your private copy of Nixpkgs until upstream has approved the change (preferably by means of releasing a new version).
