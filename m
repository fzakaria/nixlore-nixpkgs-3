From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Tue, 26 May 2020 06:42:16 +0000
Message-ID: <87726.c633837044@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-633837044
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please consider changing the fetch phase of `build-bazel-package` for this release as described [in this issue](https://github.com/NixOS/nixpkgs/issues/87922#issuecomment-632474302).

@Wulfsta  I would want to keep the two issues separate; since I do not fully understand the implications of changing the build-bazel-package function and this could be done at a later time.
