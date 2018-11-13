From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.cvxopt: 1.2.1 -> 1.2.2
Date: Tue, 13 Nov 2018 00:01:41 +0000
Message-ID: <49994.c438076955@nixpkgs.nixlore.dev>
In-Reply-To: <49994@nixpkgs.nixlore.dev>
References: <49994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49994#issuecomment-438076955
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, looks like that's too late since the libraries reference each other. Not sure how much work it is to fix the build system, previous versions worked fine tho.
