From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Thu, 24 May 2018 16:13:15 +0000
Message-ID: <40686.c391772694@nixpkgs.nixlore.dev>
In-Reply-To: <40686@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#issuecomment-391772694
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also in favor of removing support for DSA keys by default. We can use the examples to show how to re-add support.
cc @edolstra who re-added support in a7b7ac8bfb948f05c8956f8de23d806fb7686438 and 3fb170842736c9c3c10cd53675f98aa3912bf6ad.

See also 401782cb678d2e28c0f7f2d40c6421624f410148.
