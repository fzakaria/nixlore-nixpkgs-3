From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLRPCLite: init at 0.717
Date: Sun, 31 May 2020 14:43:50 +0000
Message-ID: <86780.r421501041@nixpkgs.nixlore.dev>
In-Reply-To: <86780@nixpkgs.nixlore.dev>
References: <86780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86780#pullrequestreview-421501041
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

25-xmlrpc.t tries to connect to betty.userland.com:80 which on linux results in a skipped test, but this skip is not triggered on darwin. Since this test should be skipped in any case, I recommend removing it.
