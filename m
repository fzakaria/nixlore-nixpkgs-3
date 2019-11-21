From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman doesn't work well
Date: Thu, 21 Nov 2019 11:44:08 +0000
Message-ID: <65202.c557048799@nixpkgs.nixlore.dev>
In-Reply-To: <65202@nixpkgs.nixlore.dev>
References: <65202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65202#issuecomment-557048799
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VanCoding 
> Is it possible to use podman inside a nix-shell, without requiring it to be installed globally?

Yes it is, `nix-shell -p podman conmon runc slirp4netns`. The only global configuration I had to do was set up subuids and subgids for my account.
