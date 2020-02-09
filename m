From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Carla: properly wrap plugin programs
Date: Sun, 09 Feb 2020 15:47:46 +0000
Message-ID: <68795.c583859691@nixpkgs.nixlore.dev>
In-Reply-To: <68795@nixpkgs.nixlore.dev>
References: <68795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68795#issuecomment-583859691
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped into the pyQt5 problem with Carla VST today.

I can confirm that this updated expression *fixes* the pyQt5 library problem. It is definitely an improvement over the current version, and this could be merged now.

I could obsevre too that carla-patchbay loads carla-rack instead. Not clear whether it comes from this nix expression or the upstream project.
