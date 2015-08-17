From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: patch to (optionally) hide programme paths
Date: Mon, 17 Aug 2015 22:50:33 +0000
Message-ID: <9307.c131985799@nixpkgs.nixlore.dev>
In-Reply-To: <9307@nixpkgs.nixlore.dev>
References: <9307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9307#issuecomment-131985799
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx, yes, bumping to HEAD is preferable to patching the 1.0.3 release, IMHO. Make sure to use the `fetchFromGithub` function so that we don't depend on `git` for downloading the source code, though.
