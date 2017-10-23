From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.dpdgraph: remove support for coq 8.7
Date: Mon, 23 Oct 2017 20:04:38 +0000
Message-ID: <30698.c338779976@nixpkgs.nixlore.dev>
In-Reply-To: <30698@nixpkgs.nixlore.dev>
References: <30698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30698#issuecomment-338779976
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only added dpdgraph so that it would evaluate, thinking we could subsequently fix the build error.  There are packages in all the other Coq versions that evaluate but don't build as well.
