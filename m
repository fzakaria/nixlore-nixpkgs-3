From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 19 Nov 2015 23:23:50 +0000
Message-ID: <11156.c158232164@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158232164
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Agreed. I understand this now.

Also the first question was probably a misunderstanding from me. So, would `nix-docker-merge` result an image.tar.gz, Dockerfile and the script to create the delta for the base image? So that to build x86 containers, I could call dockerImage at Nix container in VM, copy the results into darwin host and run the script on darwin host?
