From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Mon, 09 Jul 2018 11:36:41 +0000
Message-ID: <42918.c403449529@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-403449529
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out neither sage nor cvxopt are at fault but openblas. #43234
