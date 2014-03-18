From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for running nixos tests in containers, instead of VM
Date: Tue, 18 Mar 2014 13:20:21 +0000
Message-ID: <1916.c37931097@nixpkgs.nixlore.dev>
In-Reply-To: <1916@nixpkgs.nixlore.dev>
References: <1916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1916#issuecomment-37931097
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that problem too. Is there a possibilty for some hack, like
setting suid on systemd-nspawn? Tests in containers would be much faster
and would work on systems without hardware virtualisation support.
On Mar 18, 2014 2:12 PM, "Eelco Dolstra" notifications@github.com wrote:

> But such tests wouldn't work in Nix/Hydra since you can't start a
> container in a Nix build.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1916#issuecomment-37930367
> .
