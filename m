From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gzip and gnutar to default bazel-bash tools.
Date: Sat, 26 Jan 2019 20:54:22 +0000
Message-ID: <54459.c457865184@nixpkgs.nixlore.dev>
In-Reply-To: <54459@nixpkgs.nixlore.dev>
References: <54459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54459#issuecomment-457865184
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To the best of my understanding (Profpatsch wrote the test), they are evaluated by ofborg ( [#53988 (comment)](https://github.com/NixOS/nixpkgs/pull/53988#issuecomment-454484892) ).

No, not yet. The plan is to add some support to ofborg. But I haven’t had the time yet.

@GrahamcOfBorg build bazel.tests

^ @robinp I think you need to be a member for that.
