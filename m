From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable hydra jobs for some of the darwin only packages
Date: Fri, 19 May 2017 22:23:12 +0000
Message-ID: <25930.c302824714@nixpkgs.nixlore.dev>
In-Reply-To: <25930@nixpkgs.nixlore.dev>
References: <25930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25930#issuecomment-302824714
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could map over supported systems, and then recursively union the result. It will be slower but doubt it matters. I'd be happy to write that.
