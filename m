From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Mon, 12 Feb 2018 05:44:47 +0000
Message-ID: <34872.c364833543@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#issuecomment-364833543
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I didn't test it but took a quick look and looks good to me. Great that this is being worked on!

Just some general questions:

- If one wanted to add some packages to the FHS conda environment, how is that done? With overlays? Or what is (or would be) the most convenient way to support that?

- Can I easily define different conda environments for my projects? So that I add `shell.nix` to each of my project directory and those files can add whatever system packages the project needs to the conda FHS environment. Then, instead of running `conda-shell`, I'd run `nix-shell` in the project directory. Should some instructions on this be added?

I'm relatively new to nix so I suppose these are quite easy to achieve, but just wondering what is the "correct" way.
