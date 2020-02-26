From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 11:41:37 +0000
Message-ID: <81033.c591384086@nixpkgs.nixlore.dev>
In-Reply-To: <81033@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#issuecomment-591384086
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just duplicate the whole expression instead of factoring out a common part. The expression for Bazel 2 should be able to move freely, and 1 should remain stable.
