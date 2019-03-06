From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 06 Mar 2019 20:47:21 +0000
Message-ID: <53120.c470270114@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-470270114
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


A few updates since I last tried this:

William Casarin <notifications@github.com> writes:
> So I gave this a spin. It's pretty much unusable for me, I had to rollback.
>
> Issues:
>
>   - Video was flickering, everything is much slower

The flickering was happened with 3d/2d acceleration turned on. When I
turn it off, no more ficker

>   - Couldn't get oracle vm extension to work

I didn't have the nix option set, this works now.
