From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Wed, 03 Jan 2018 21:31:55 +0000
Message-ID: <31492.c355133186@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-355133186
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more investigation: the bazel patch is not applied in the tensorflow-new branch nor in master. (In fact it won't apply). But after rebasing it is attempted (but fails). Fixing or disabling the patch yields to a build failure for tensorflow.
