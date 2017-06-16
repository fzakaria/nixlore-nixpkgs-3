From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules/protobuf: fix darwin build by using $CXX instead of $CC
Date: Fri, 16 Jun 2017 10:06:27 +0000
Message-ID: <26606.c308987316@nixpkgs.nixlore.dev>
In-Reply-To: <26606@nixpkgs.nixlore.dev>
References: <26606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26606#issuecomment-308987316
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious travis failures: linux `travis-nox-review-pr.sh nox pr` fails because output exceeds 4MB, but seems fine otherwise. osx `travis-nox-review-pr.sh nox pr` fails because of a segmentation fault in `python2.7-protobuf-3.0.2` unit test `testMergeFrom (google.protobuf.internal.message_test.Proto3Test)`
