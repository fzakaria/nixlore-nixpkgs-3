From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: add fixed output test case
Date: Wed, 24 Jul 2019 16:26:56 +0000
Message-ID: <63645.c514703881@nixpkgs.nixlore.dev>
In-Reply-To: <63645@nixpkgs.nixlore.dev>
References: <63645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63645#issuecomment-514703881
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>We should also add `bazel-buildtools` to the downstream tests.</s> It doesn’t use bazel …

> Not currently. If nobody else steps up, it'll have to wait for a week or two.

I’ll remove it from the dependency test for now and open a new issue.
