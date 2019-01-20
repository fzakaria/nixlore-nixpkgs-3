From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coredns: How to handle manual deps in parallel to vendored deps
Date: Sun, 20 Jan 2019 13:15:17 +0000
Message-ID: <54369.c455865637@nixpkgs.nixlore.dev>
In-Reply-To: <54369@nixpkgs.nixlore.dev>
References: <54369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54369#issuecomment-455865637
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this seems to be their regular workflow even on `master`. I couldn't build the tag `v1.3.1` without running `make godeps` before `go build`
