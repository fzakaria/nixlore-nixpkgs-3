From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyopenssl: 0.15.1 -> 16.0.0
Date: Thu, 11 Aug 2016 16:52:43 +0000
Message-ID: <17641.c239221277@nixpkgs.nixlore.dev>
In-Reply-To: <17641@nixpkgs.nixlore.dev>
References: <17641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17641#issuecomment-239221277
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if those two packages aren't updatable, you can probably just apply this commit as patch:

pyca/pyopenssl@f8b29ba
