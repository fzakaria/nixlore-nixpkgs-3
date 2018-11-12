From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.cvxopt: 1.2.1 -> 1.2.2
Date: Mon, 12 Nov 2018 23:00:44 +0000
Message-ID: <49994.c438059977@nixpkgs.nixlore.dev>
In-Reply-To: <49994@nixpkgs.nixlore.dev>
References: <49994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49994#issuecomment-438059977
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the libraries in `suitesparse` are the actual issue, the `install_name` are pointing to the build directory instead of the output.
