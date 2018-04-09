From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox appliance: make /etc/nixos files mimic a fresh install
Date: Mon, 09 Apr 2018 10:33:58 +0000
Message-ID: <38429.c379708342@nixpkgs.nixlore.dev>
In-Reply-To: <38429@nixpkgs.nixlore.dev>
References: <38429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38429#issuecomment-379708342
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. The friendly `configuration.nix` is only present when you install from scratch.  The one in the virtualbox image hides its configuration deep in the repository. 

The goal of this issue would be that using the virtualbox image just bypasses doing the various partitioning and install steps. But the end result in `/etc/nixos` looks like you ran those steps just the same.

I'm not far enough along to know how to implement that or how difficult it would be.
