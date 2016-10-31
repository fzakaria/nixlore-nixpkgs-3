From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate `loaOf`
Date: Mon, 31 Oct 2016 18:07:55 +0000
Message-ID: <1800.c257372692@nixpkgs.nixlore.dev>
In-Reply-To: <1800@nixpkgs.nixlore.dev>
References: <1800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1800#issuecomment-257372692
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still wonder what @shlevy meant by "doesn't merge well", as that seems to be the key point.

The problem is that you cannot make list element modular.  Using list in NixOS breaks the modularity.
