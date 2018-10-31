From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardkernel: 4.14.73-149 -> 4.14.78-150
Date: Wed, 31 Oct 2018 18:49:03 +0000
Message-ID: <49535.c434804542@nixpkgs.nixlore.dev>
In-Reply-To: <49535@nixpkgs.nixlore.dev>
References: <49535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49535#issuecomment-434804542
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What slightly confuses me is that this causes a bunch of rebuilds for other platforms.
And why does Hydra build hardkernel modules ? https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=hardkernel
