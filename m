From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_latest: 2.1.0 -> 3.0.0
Date: Fri, 17 Apr 2020 01:50:22 +0000
Message-ID: <85356.c614991870@nixpkgs.nixlore.dev>
In-Reply-To: <85356@nixpkgs.nixlore.dev>
References: <85356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85356#issuecomment-614991870
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazel releases a new major at most every 3 months, according to:

https://docs.google.com/document/d/1NCKLVwYMMp7Wjpb4-49FuVCWmQci6i4WZQVvm3u-WcI/edit#heading=h.t52pudpvuk1s

Bazel 1.0.0: 2019-10-10 https://github.com/bazelbuild/bazel/releases/tag/1.0.0
Bazel 2.0.0: 2019-12-19 https://github.com/bazelbuild/bazel/releases/tag/2.0.0
Bazel 3.0.0: 2020-04-06 https://github.com/bazelbuild/bazel/releases/tag/3.0.0

This is why I think there's too many version to keep them all regardless of whether another derivation is using them or not.
