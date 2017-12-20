From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Wed, 20 Dec 2017 14:07:40 +0000
Message-ID: <31965.c353072025@nixpkgs.nixlore.dev>
In-Reply-To: <31965@nixpkgs.nixlore.dev>
References: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965#issuecomment-353072025
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prioritization is a tiny nitpick.  A really proper solution would be via a machine-wide [jobserver coordinating this](https://www.gnu.org/software/make/manual/html_node/POSIX-Jobserver.html).
