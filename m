From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: graalvm 19.2.1 -> 20.0.0 (plus some refactoring)
Date: Sun, 31 Jan 2021 13:17:40 +0000
Message-ID: <86244.c770381271@nixpkgs.nixlore.dev>
In-Reply-To: <86244@nixpkgs.nixlore.dev>
References: <86244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86244#issuecomment-770381271
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`graalvm8`, not `graalvm8-ce` or `graalvm8-ee`, is not updated.  `graalvm8-ce` and `graalvm8-ee` are binary packages while `graalvm8` builds from the source.
