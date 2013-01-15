From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Tue, 15 Jan 2013 23:02:02 +0000
Message-ID: <66.c12294721@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-12294721
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally virtualenv toggle inclusion of `site-packages` via `--no-site-packages`. However, with nix, the toggled `site-packages` are always empty. Do we have a way to supply packages to a virtualenv, except installing them into the virtualenv?
