From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix for bazel settings for intel mkl, dnnl
Date: Sun, 20 Oct 2019 21:29:43 +0000
Message-ID: <69454.c544294696@nixpkgs.nixlore.dev>
In-Reply-To: <69454@nixpkgs.nixlore.dev>
References: <69454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69454#issuecomment-544294696
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I attempted to test the `enableCuda` branch, but it looks like the recent merge of Bazel 1.0 (#69252) now breaks tensorflow since that version of Bazel is known to be incompatible.
> 
> You reference this in the WIP PRs, but I think it affects even the master branch.

Right, we'll have to wait for upstream on this. Looks like someone is [on it](https://github.com/tensorflow/tensorflow/pull/33415). Of course if you want to take a shot at fixing this yourself, feel free to :)
