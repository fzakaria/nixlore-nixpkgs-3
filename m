From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 18:48:29 +0000
Message-ID: <33480.c355843290@nixpkgs.nixlore.dev>
In-Reply-To: <33480@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#issuecomment-355843290
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, thanks for working with me on this.  And the reviewers :+1:.

I'll think how to best proceed, probably nuking both of these PR's and pulling out things that are less "controversial".

I think the current guidelines are something like:
1) Doesn't induce a mass-rebuild for non-cross (these should be sent to staging, separately)

2a) On the build-frontier for cross-compilation as currently shown by Hydra
or
2b) trivial/minor/"obvious" such as fixing incorrect use of nativeBuildInputs

... sound good?
