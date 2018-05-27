From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving Linux Kernels out of all-packages.nix
Date: Sun, 27 May 2018 03:52:28 +0000
Message-ID: <40190.c392303510@nixpkgs.nixlore.dev>
In-Reply-To: <40190@nixpkgs.nixlore.dev>
References: <40190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40190#issuecomment-392303510
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE 2: seems to be a bit flakey, Github is having trouble reproducing
~~UPDATE: seems this might've been some sort of issue on my end...~~

all-packages.nix is broken in the Github UI - it only shows about 15k packages when there are 21.5k packages and also don't think it searches the remaining text I think this adds some weight to the idea of trying to split the file up.

Reported to Github just now and recorded it at https://github.com/isaacs/github/issues/1258
