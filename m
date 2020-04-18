From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_latest: 2.1.0 -> 3.0.0
Date: Sat, 18 Apr 2020 03:07:28 +0000
Message-ID: <85356.c615545686@nixpkgs.nixlore.dev>
In-Reply-To: <85356@nixpkgs.nixlore.dev>
References: <85356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85356#issuecomment-615545686
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tensorflow 2.1.0 (latest stable release) requires bazel 0.29; they're currently doing the release candidates for 2.2.0, which looks like it's going to be on bazel 3.0:
https://github.com/tensorflow/tensorflow/commit/2f65c2468d7ff69df9caed94fa4cd6e01d1bd87a 

So it might be OK to drop bazel 2.0.
