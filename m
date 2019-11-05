From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Tue, 05 Nov 2019 05:01:57 +0000
Message-ID: <67423.c549663661@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#issuecomment-549663661
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At work we are developing an extension for JupyterLab.  I'd really like to be able to write a nix expression to be able to create a development environment for JupyterLab extensions.

We are developing against a post-1.0 version of JupyterLab, so ideally I'd like to use this PR along with [`jupyterWith`](https://github.com/tweag/jupyterWith).

@Infinisil Is there anything you need help with to get this PR in a state where it can be merged in?
