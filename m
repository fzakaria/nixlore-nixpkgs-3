From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Glibc to 2.23
Date: Tue, 23 Feb 2016 11:03:14 +0000
Message-ID: <13104.c187653543@nixpkgs.nixlore.dev>
In-Reply-To: <13104@nixpkgs.nixlore.dev>
References: <13104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13104#issuecomment-187653543
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we need to decide whether we want the bleeding edge or not :-) I guess I could fire off a jobset to see how much breakage 2.23 causes.

Meanwhile, there is a jobset for 2.22: http://hydra-test.nixos.org/jobset/nixpkgs/glibc-2.22. (This is also a test of the new Hydra queue runner that uploads build results directly to an S3 binary cache. The cache is `http://nix-test-cache.s3.amazonaws.com/`, public key `test.nixos.org-1:pjXm8QJl1Gsxfxjpe+R9acIs5kNvW1lIS/i/bAFnHgM=`).
