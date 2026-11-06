From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-cli: 0.4.0 -> 0.5.4
Date: Fri, 06 Nov 2026 15:26:17 +0000
Message-ID: <584013.r5802416986@nixpkgs.nixlore.dev>
In-Reply-To: <584013@nixpkgs.nixlore.dev>
References: <584013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584013#pullrequestreview-5802416986
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106152617.XcQM9G6YjR1ulTG-VQomC5ww7SyvPtq4WIv1fIX3ot4@z>

Changes requested.

A few more issues, it seems:
> /job/127969329175#step:6:851)
  anytype-cli> ok         github.com/anyproto/anytype-cli/core/config     0.010s
  anytype-cli> ok         github.com/anyproto/anytype-cli/core/credentials        0.068s
  anytype-cli> # github.com/anyproto/anytype-cli/core/grpcserver.test
  anytype-cli> ld: warning: directory not found for option '-L/nix/build/nix-4375-2163677102/go/pkg/mod/github.com/anyproto/anytype-heart@v0.51.6/pkg/lib/localstore/ftsearch/../../../../deps/libs/darwin-arm64'
  anytype-cli> ok         github.com/anyproto/anytype-cli/core/grpcserver 0.975s
  anytype-cli> --- FAIL: TestPrivateFileChecksMacOSACLsOnOpenedDescriptor (0.01s)
  anytype-cli>     --- FAIL: TestPrivateFileChecksMacOSACLsOnOpenedDescriptor/none (0.00s)
  anytype-cli>         acl_darwin_test.go:35: remove fixture ACL: fork/exec /bin/chmod: operation not permitted:
  anytype-cli>     --- FAIL: TestPrivateFileChecksMacOSACLsOnOpenedDescriptor/deny (0.00s)
  anytype-cli>         acl_darwin_test.go:39: add fixture ACL: fork/exec /bin/chmod: operation not permitted:
  anytype-cli>         acl_darwin_test.go:35: remove fixture ACL: fork/exec /bin/chmod: operation not permitted:
  anytype-cli>     --- FAIL: TestPrivateFileChecksMacOSACLsOnOpenedDescriptor/read_allow (0.00s)
  anytype-cli>         acl_darwin_test.go:42: add fixture ACL: fork/exec /bin/chmod: operation not permitted:
  anytype-cli>         acl_darwin_test.go:35: remove fixture ACL: fork/exec /bin/chmod: operation not permitted:
  anytype-cli>     --- FAIL: TestPrivateFileChecksMacOSACLsOnOpenedDescriptor/deny_then_allow (0.00s)
  anytype-cli>         acl_darwin_test.go:39: add fixture ACL: fork/exec /bin/chmod: operation not permitted:
  anytype-cli>         acl_darwin_test.go:35: remove fixture ACL: fork/exec /bin/chmod: operation not permitted:
  anytype-cli> --- FAIL: TestWriteJSONRejectsInheritedGrantBeforeWriting (0.00s)
  anytype-cli>     acl_darwin_test.go:58: add fixture ACL: fork/exec /bin/chmod: operation not permitted:
  anytype-cli> FAIL
  anytype-cli> FAIL       github.com/anyproto/anytype-cli/core/localstate 0.032s
  anytype-cli> FAIL
