From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New dask-jobqueue 0.3.0, docrep 0.2.3. Updated distributed 1.15.1 -> 1.22.1
Date: Tue, 07 Aug 2018 21:46:07 +0000
Message-ID: <44637.c411213234@nixpkgs.nixlore.dev>
In-Reply-To: <44637@nixpkgs.nixlore.dev>
References: <44637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44637#issuecomment-411213234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of removing `meta.maintainers`, why not add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix? This should be done in an additional commit before the existing ones.
Also, please create a separate commit for each package and format the commit messages according to the guidelines, e.g. `pythonPackages.docrep: init at 0.2.3`.
