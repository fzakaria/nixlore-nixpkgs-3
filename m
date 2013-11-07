From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Thu, 07 Nov 2013 18:54:49 +0000
Message-ID: <1088.c27994997@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-27994997
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like your article, but not so much the idea with supervisor.

Systemd runs just fine in linux containers. When i will have time(right
after i write new python generator with @garbas) i will make virtualization
script that builds linux container, that will eventually run on docker.
On Nov 7, 2013 4:45 PM, "Zef Hemel" notifications@github.com wrote:

> Regarding provisioning Docker images with Nix:
> http://zef.me/6049/nix-docker
> 
> Now the embarrassing thing left is that you can't actually run these
> containers on NixOS which is what this issue is about :)
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1088#issuecomment-27976582
> .
