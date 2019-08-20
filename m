From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Tue, 20 Aug 2019 23:19:43 +0000
Message-ID: <66496.c523232161@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-523232161
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot I am working on refactoring of nixos kubernetes module, that will also take into account this package, it's avalibe here: https://github.com/xtruder/nixpkgs/tree/nixos/kubernetes/refactoring
It's mostly functional and has improved unit and e2e tests tests, but I was not yet ready to publish pull request. I will make so that tests pass with all versions of kubernetes.
