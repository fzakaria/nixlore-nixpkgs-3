From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS in a container with a non-NixOS host is painful
Date: Sun, 29 Oct 2017 08:30:00 +0000
Message-ID: <9884.c340245653@nixpkgs.nixlore.dev>
In-Reply-To: <9884@nixpkgs.nixlore.dev>
References: <9884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9884#issuecomment-340245653
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so not being able to downloading stuff from hydra was fixed, yay! That indeed makes things much easier already.

I tried it with building my own containerTarball, but I only fixed /etc/os-release and couldn't figure out the /init part. Have to test this soon!
