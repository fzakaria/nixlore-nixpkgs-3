From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.0.1 -> 2.0.2
Date: Thu, 15 Mar 2018 15:41:11 +0000
Message-ID: <36081.c373421407@nixpkgs.nixlore.dev>
In-Reply-To: <36081@nixpkgs.nixlore.dev>
References: <36081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36081#issuecomment-373421407
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe I also added an explicit `installCheckPhase` in #36283 that checks the output of `vagrant --version`.
