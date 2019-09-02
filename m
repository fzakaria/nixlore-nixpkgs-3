From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: simplify derivation
Date: Mon, 02 Sep 2019 21:10:53 +0000
Message-ID: <67954.c527243489@nixpkgs.nixlore.dev>
In-Reply-To: <67954@nixpkgs.nixlore.dev>
References: <67954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67954#issuecomment-527243489
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should avoid depending on `.git` in builds. In this case it seems to be easy to pass in what is needed.
