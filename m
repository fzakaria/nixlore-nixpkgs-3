From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Tue, 11 Feb 2020 09:59:43 +0000
Message-ID: <79771.r356502077@nixpkgs.nixlore.dev>
In-Reply-To: <79771@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#pullrequestreview-356502077
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @ikervagyok. Thank you for the contribution. It's nice to see that there is more and more HPC activity with Nix. As a general comment: this is a big PR that addresses several different issues.
It may be better to split it it up in several PRs (e.g. lammps, openmpi, slurm). It would also simplify the review if you could briefly comment how you have tested the additional features. 
In my experience it is one thing to get things to compile but a completely separate thing to make them work. There is usually some fine tuning involved. I test drive new packages in my own [overlay](https://github.com/markuskowa/NixOS-QChem) before I upstream them (feel free to copy from the overlay what you need).
