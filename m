From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyslurm: 20180604 -> 20180811
Date: Fri, 07 Sep 2018 13:40:48 +0000
Message-ID: <46187.c419442711@nixpkgs.nixlore.dev>
In-Reply-To: <46187@nixpkgs.nixlore.dev>
References: <46187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46187#issuecomment-419442711
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are completely right sorry. It looks like they limit the version support. That latest commit just incremented the max version `__max_slurm_hex_version__ = "0x110b09"`.
