From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updates for libvirt and friends
Date: Wed, 18 Feb 2015 03:35:15 +0000
Message-ID: <6416.c74805820@nixpkgs.nixlore.dev>
In-Reply-To: <6416@nixpkgs.nixlore.dev>
References: <6416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6416#issuecomment-74805820
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis build failed related to pythonPackages.libvirt, it shouldn't be building other than 2.x which worked on my local. It should build for python 3 as well actually, will investigate that failure.
