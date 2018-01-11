From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: enforce python-modules path
Date: Thu, 11 Jan 2018 01:58:08 +0000
Message-ID: <33725.c356799754@nixpkgs.nixlore.dev>
In-Reply-To: <33725@nixpkgs.nixlore.dev>
References: <33725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33725#issuecomment-356799754
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like `pkgs/development/python-modules` only for modules (libraries).

`awscli` and `aws_shell` are CLI programs that just happen to be written in python so I don't really think they belong in the `python-modules` directory.
