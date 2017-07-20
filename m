From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pytest: 3.0.7 -> 3.1.3
Date: Thu, 20 Jul 2017 13:45:02 +0000
Message-ID: <27518.c316707484@nixpkgs.nixlore.dev>
In-Reply-To: <27518@nixpkgs.nixlore.dev>
References: <27518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27518#issuecomment-316707484
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build and pass the test suite for `SQLAlchemy` with pytest 3.1.3. Do you have another problematic package you can think of so I can see if it is still problematic (I cannot run nox-review since it triggers too much rebuild for my computer)?

Should this be pushed to `python-wip` to have a clearer view of what gets broken?
