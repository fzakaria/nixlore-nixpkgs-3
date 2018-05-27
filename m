From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto fonts and tools: update to newer tagged releases
Date: Sun, 27 May 2018 20:39:07 +0000
Message-ID: <31543.c392364575@nixpkgs.nixlore.dev>
In-Reply-To: <31543@nixpkgs.nixlore.dev>
References: <31543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31543#issuecomment-392364575
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this PR increased the size of the noto-fonts closure from 25 MiB to 302 MiB. Since noto-fonts is included by the NixOS plasma module by default, we should either revert this PR or remove the noto-fonts dependency.

Ping @ttuegel who originally added the dependency on noto-fonts in .285061d50c1f0216a420a811d812e31ad4fe88a7.
