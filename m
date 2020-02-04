From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: remove
Date: Tue, 04 Feb 2020 01:32:28 +0000
Message-ID: <68469.c581700473@nixpkgs.nixlore.dev>
In-Reply-To: <68469@nixpkgs.nixlore.dev>
References: <68469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68469#issuecomment-581700473
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken due to https://github.com/bazelbuild/bazel/issues/10280. I'm going to change the PR back to deleting this package.
