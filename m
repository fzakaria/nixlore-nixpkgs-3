From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Tue, 20 Nov 2018 16:54:20 +0000
Message-ID: <49807.c440346281@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-440346281
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unaware of `link` and how it works but if it were able to isolate each extension this that might just solve it. Looks promising. I would really appreciate help in this area but I will be looking into it as well. Anything we can do to make the extensions a derivation is perfect

**edit:** @MMesch after looking more carefully https://github.com/jupyterlab/jupyterlab/blob/master/jupyterlab/commands.py#L659-L684 it looks link `jupyter labextension link <path to extension>`. Would work. I would like to work on this but I think that it deserves another PR. As this PRs goal was to add some of the packages. I will open another PR that we should discus in.

This PR is still ready for merge.
