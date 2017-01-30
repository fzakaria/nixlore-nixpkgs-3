From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python*Packages.pytest: defaults to pytest_30
Date: Mon, 30 Jan 2017 19:43:37 +0000
Message-ID: <22280.c276168452@nixpkgs.nixlore.dev>
In-Reply-To: <22280@nixpkgs.nixlore.dev>
References: <22280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22280#issuecomment-276168452
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix actually, I just realized that not all Python packages are build by the jobset that instance uses. So, for testing all Python packages I recommend you still use the `python-wip` branch.
