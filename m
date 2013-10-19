From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Sat, 19 Oct 2013 16:20:04 +0000
Message-ID: <1088.c26653073@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-26653073
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be interesting to run only small lightweight nixos containers
where only needed closure would be copied and systemd would be used for
process managment. I will try to strip down nixos build and make it run in
lxc once i will have time. This could be integrated with docker and the
magic.

It would still be nice to get docker running on nixos, but for me, said
above is priority.
On Oct 19, 2013 6:02 PM, "Rickard Nilsson" notifications@github.com wrote:

> I second @offlinehacker https://github.com/offlinehacker. If we can run
> Nixos conveniently in LXC with libvirt, and share the nix store from the
> host, we basically have docker functionality, but in a more flexible way
> than docker, since we can use configuration.nix to setup the guest.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1088#issuecomment-26652652
> .
