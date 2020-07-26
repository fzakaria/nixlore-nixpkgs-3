From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: 10.0.0 -> 10.0.1
Date: Sun, 26 Jul 2020 17:04:05 +0000
Message-ID: <88248.c664014211@nixpkgs.nixlore.dev>
In-Reply-To: <88248@nixpkgs.nixlore.dev>
References: <88248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88248#issuecomment-664014211
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI `recommonmark` is marked as broken for now (on master). As a result llvmPackages 8-10 can't be build completely (manpages for llvm fail). Older versions are not affected, because they don't use recommonmark.

I think we can remove (comment out) the llvm manpages for 8 until 10 (and the lldb for 10) since it can't be viewed with `man` anyways.

What do you think @ggreif @matthewbauer ?
