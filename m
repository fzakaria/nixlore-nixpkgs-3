From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Wed, 01 May 2013 11:14:47 +0000
Message-ID: <310.c17277146@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-17277146
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`foo_1_0 = callPackage ../foo/bar { version = "1.0"; sha256 = "abcdef"; };`

This looks very nice and readable. Is it possible to use that in current nix/nixpkgs? I.e. does it it work out-of-the-box or does it require ../foo/bar/default.nix to do some tricks?
