From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python*Packages.pytest: defaults to pytest_30
Date: Mon, 30 Jan 2017 17:21:14 +0000
Message-ID: <22280.c276126282@nixpkgs.nixlore.dev>
In-Reply-To: <22280@nixpkgs.nixlore.dev>
References: <22280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22280#issuecomment-276126282
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix, if you want to test this, then I recommend just switching to python 3.0, and push to `python-wip` branch. A job is created at https://headcounter.org/hydra/jobset/iElectric/python-wip. You can then see which packages fail with 3.0 and set those to 2.9.
