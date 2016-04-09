From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2016.02.13 -> 2016.04.06
Date: Sat, 09 Apr 2016 18:11:15 +0000
Message-ID: <14558.c207823766@nixpkgs.nixlore.dev>
In-Reply-To: <14558@nixpkgs.nixlore.dev>
References: <14558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14558#issuecomment-207823766
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that `python35Packages.pafy` fails without this patch. On my machine, everything builds except for `bomi` which fails du to oom, so is surely unrelated.
