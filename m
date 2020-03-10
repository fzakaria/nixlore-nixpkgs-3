From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 19.05.5.1 -> 20.02.4.1
Date: Tue, 10 Mar 2020 23:35:45 +0000
Message-ID: <81606.c597371323@nixpkgs.nixlore.dev>
In-Reply-To: <81606@nixpkgs.nixlore.dev>
References: <81606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81606#issuecomment-597371323
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a computer setup at the moment to test the new slurm, but the diff LGTM.  I've opened an issue upstream with `pyslurm` to try to get an idea of how long / when they plan on upgrading:
https://github.com/PySlurm/pyslurm/issues/172

Ideally, we'd wait for pyslurm to cut a release, which would also give us some time to wait for any bugfix releases of slurm itself to shake out.  If pyslurm expects to take a while absorbing the upgrade, then perhaps we could create multiple versions of the slurm package?
