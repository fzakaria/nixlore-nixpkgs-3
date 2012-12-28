From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow /niximpure/impure.sh impurity, only for users wanting it
Date: Fri, 28 Dec 2012 03:26:14 +0000
Message-ID: <229.c11724490@nixpkgs.nixlore.dev>
In-Reply-To: <229@nixpkgs.nixlore.dev>
References: <229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229#issuecomment-11724490
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If stdenv-updates is to be merged soon, can we revert this for now? I'm working on another solution that is more general and in principle has the potential to be more safe (though a careless administrator could easily open a security/purity hole with mine as well), and I'd at least like the chance to put forth a full proof-of-concept before an alternate solution hits master.
