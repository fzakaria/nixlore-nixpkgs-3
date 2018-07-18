From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: use wrapper for scripts and add mpris script
Date: Wed, 18 Jul 2018 21:14:02 +0000
Message-ID: <43632.c406076454@nixpkgs.nixlore.dev>
In-Reply-To: <43632@nixpkgs.nixlore.dev>
References: <43632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43632#issuecomment-406076454
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple scripts in a single `--script` don't work for me either. I will file an upstream bug. Also, was there a `--scripts` with an *s* option before? I saw this one in your original PR but it doesn't work at all now.

About `mpv.WithScripts` I don't know what the preferred/better way is. I've done some grepping on the repo and using a seperate attribute seemed more common to me.
