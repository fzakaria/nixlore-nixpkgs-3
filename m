From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Many packages from SciPy sprints important to numpy, scipy, numba, matplotlib
Date: Mon, 15 Jul 2019 12:22:55 +0000
Message-ID: <64751.c511380083@nixpkgs.nixlore.dev>
In-Reply-To: <64751@nixpkgs.nixlore.dev>
References: <64751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64751#issuecomment-511380083
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a great opportunity for us to get more attention to nix. Currently a lot of work is being out into doing this work with conda (however due to conda structure they are not able to test all downstream packages -- it's a manual process for them). Getting nix to build current master  and downstream packages of many repositories is really not that difficult. The only issue I've run into is that some nix derivations were configured to build the pypi tarbal not GitHub. Do you have any advice? What would the resources required be? Ive considered using Hercules CI and hydra. I see the build infrastructure being the harder part. I'm determined to get the POC working and know how to get this noticed once it is working.
