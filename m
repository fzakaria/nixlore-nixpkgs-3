From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google compute engine image uses wrong MTU for eth0
Date: Sun, 08 Apr 2018 07:15:27 +0000
Message-ID: <38543.c379526947@nixpkgs.nixlore.dev>
In-Reply-To: <38543@nixpkgs.nixlore.dev>
References: <38543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38543#issuecomment-379526947
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that fix was enough for me, though I don't know if it works in all situations, or if DHCP is not picking up some parameter like it is supposed to. I don't really know how to proceed with a fix for sure, but I thought I would document the issue.
