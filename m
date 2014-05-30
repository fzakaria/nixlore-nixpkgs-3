From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Fri, 30 May 2014 11:40:56 +0000
Message-ID: <1088.c44641869@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-44641869
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Nixos should run if you do `sudo docker run --privileged nixos`, but without it, in current configuration, i doubt it. Also docker is too constrained in my opinion anyway and not solution for real virtualization.
