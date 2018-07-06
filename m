From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig: failure to build
Date: Fri, 06 Jul 2018 07:25:34 +0000
Message-ID: <42660.c402950638@nixpkgs.nixlore.dev>
In-Reply-To: <42660@nixpkgs.nixlore.dev>
References: <42660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42660#issuecomment-402950638
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of sysdig supports Linux 4.16 and older; it does not support `linuxPackages_latest` (4.17): https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=sysdig
