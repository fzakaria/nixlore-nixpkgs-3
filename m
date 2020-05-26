From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Tue, 26 May 2020 09:25:25 +0000
Message-ID: <87726.c633913875@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-633913875
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @avdv I just thought a major version change would be a good time to introduce that,

`build-bazel-package` should be completely orthogonal to the major bazel version, they are going to release a new one every three months.



> @Profpatsch there is no bazel-latest directory, you mean we should introduce that instead of bazel_3, right?

I was looking at an old branch, I suggest we rename `bazel_2` to `bazel_3` and then just change things in-place.
