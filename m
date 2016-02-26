From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure: package qemu 2.2.0 to fix VHD creation
Date: Fri, 26 Feb 2016 19:00:52 +0000
Message-ID: <13114.c189425144@nixpkgs.nixlore.dev>
In-Reply-To: <13114@nixpkgs.nixlore.dev>
References: <13114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13114#issuecomment-189425144
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I've been doing initial experiments, but yes, I have been able to successfully generate a VHD, upload, boot it and SSH into it. Thanks to @Phreedom's work.

I have a couple of end goals:
1. Move my development environment from a home server to a powerful, on-demand Azure instance. NixOS makes me feel comfortable about being able to trivially recreate my VM, and I just use it for doing dev in git repos.
2. Be able to bring up a cluster of machines with services preconfigured to run via NixOps. I think I could theoretically have very easy-to-follow bring-ups for a variety of interesting services.

I have some of this WIP stuff in a repo: https://github.com/colemickens/azure-toolkit/tree/master/nixos-arm

Take a look. My email me if you like. `first.last@gmail.com`. I'd be very interested to chat and hear more about what you're after.
