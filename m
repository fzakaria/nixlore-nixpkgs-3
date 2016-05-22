From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda cannot be used with AgdaStdlib from Nixpkgs
Date: Sun, 22 May 2016 18:57:21 +0000
Message-ID: <15617.c220849376@nixpkgs.nixlore.dev>
In-Reply-To: <15617@nixpkgs.nixlore.dev>
References: <15617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15617#issuecomment-220849376
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interface files are fixed by #15595. As for tying stdlib versions to Agda versions, I'm not sure how we could go about that, other than by being quick about updating `AgdaStdlib`. We could keep different versions of Agda, but its way of working generally requires global installation (for `agda-mode`, at least).
