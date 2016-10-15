From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide `python` symlink for Python3
Date: Sat, 15 Oct 2016 08:40:25 +0000
Message-ID: <19554.c253971208@nixpkgs.nixlore.dev>
In-Reply-To: <19554@nixpkgs.nixlore.dev>
References: <19554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19554#issuecomment-253971208
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa `python-wip` is occasionally used to test changes. It's tracked by another Hydra, https://headcounter.org/hydra/jobset/iElectric/python-wip

I will create a new branch here called `python3` where we can work on. Whenever we want to build against this Hydra, I can push it to `python-wip`. If we get a bit further we can also ask for a job on `hydra.nixos.org`
