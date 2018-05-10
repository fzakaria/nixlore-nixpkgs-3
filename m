From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving Linux Kernels out of all-packages.nix
Date: Thu, 10 May 2018 20:52:55 +0000
Message-ID: <40190.c388182284@nixpkgs.nixlore.dev>
In-Reply-To: <40190@nixpkgs.nixlore.dev>
References: <40190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40190#issuecomment-388182284
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have an opinion an a name? Originally ```linux``` would be the name to match ```darwin``` & ```windows``` attributes, but there is currently an attribute named ```linux``` (which refers to the kernel). So something like either ```linuxOnly``` or ```linuxKernels``` are the most likely choices.
