From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel.tests: update the protobuf test to the latest protobuf version
Date: Tue, 09 Jun 2020 12:50:54 +0000
Message-ID: <74216.c641270198@nixpkgs.nixlore.dev>
In-Reply-To: <74216@nixpkgs.nixlore.dev>
References: <74216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74216#issuecomment-641270198
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the bazel `WORKSPACE` file already defines protobuf and dependencies: https://github.com/NixOS/nixpkgs//blob/master/pkgs/development/tools/build-managers/bazel/bazel_3/src-deps.json#L146-L168

We should really run the test against that, otherwise it doesn’t make much sense I think.
