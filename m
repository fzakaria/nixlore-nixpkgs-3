From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Wed, 07 Nov 2018 09:36:57 +0000
Message-ID: <44439.c436562874@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-436562874
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we ever find a way to specify timeouts properly

It should be worth a look to see [how bazel does it](https://docs.bazel.build/versions/master/be/common-definitions.html#common-attributes-tests), and also other build tools that support tests.
