From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a script to add git branches for each channel.
Date: Wed, 17 Dec 2014 19:39:17 +0000
Message-ID: <5362.c67380147@nixpkgs.nixlore.dev>
In-Reply-To: <5362@nixpkgs.nixlore.dev>
References: <5362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5362#issuecomment-67380147
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens 

> can you add a comment explaining how to use it?

Just run it in your nixpkgs repository, and the script will add the branches for you, do we have maintainer script documentation in the manual?  You can even use GIT_DIR=… if you have a bare repository ;)
