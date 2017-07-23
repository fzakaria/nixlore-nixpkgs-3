From: "kingarrrt" <kingarrrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.setuptools_scm: 1.15.0 -> 1.15.6
Date: Sun, 23 Jul 2017 10:03:19 +0000
Message-ID: <25581.c317242126@nixpkgs.nixlore.dev>
In-Reply-To: <25581@nixpkgs.nixlore.dev>
References: <25581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25581#issuecomment-317242126
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still a problem - comment out the propagatedBuildInputs line and you will see test failures.

Just rebased off master and updated from 15.5.5 to 15.5.6.
