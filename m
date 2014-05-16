From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: Update to 5.1.2
Date: Fri, 16 May 2014 03:56:21 +0000
Message-ID: <2653.c43294063@nixpkgs.nixlore.dev>
In-Reply-To: <2653@nixpkgs.nixlore.dev>
References: <2653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2653#issuecomment-43294063
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that struck me: I figured everything I'd need would be on Hydra (or better yet, on the ISO). I'm installing into a Virtualbox VM; perhaps that results in some different build inputs from Hydra, resulting in no suitable substitute?

Regardless of the explanation, it would definitely be nice to have better reproducibility in installation, or at least a good writeup on how to rescue yourself when a the url for a core package no longer valid.
