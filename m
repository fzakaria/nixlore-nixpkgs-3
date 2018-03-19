From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Mon, 19 Mar 2018 15:17:40 +0000
Message-ID: <34980.r105003210@nixpkgs.nixlore.dev>
In-Reply-To: <34980@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#pullrequestreview-105003210
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please replace `python test.py` by `${python.interpreter} test.py`.
