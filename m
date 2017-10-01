From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix thumbnailer path
Date: Sun, 01 Oct 2017 15:27:03 +0000
Message-ID: <29984.c333384273@nixpkgs.nixlore.dev>
In-Reply-To: <29984@nixpkgs.nixlore.dev>
References: <29984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29984#issuecomment-333384273
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no fixed number; I'm just trying to choose reasonably to avoid overloading Hydra while not delaying small rebuilds unnecessarily.  The "trunk jobset" currently shows ~40k jobs, composed of three platforms, and this will make under a thousand, most likely.
