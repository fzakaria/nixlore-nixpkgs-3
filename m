From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Thu, 24 Oct 2019 03:55:57 +0000
Message-ID: <65041.c545732167@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-545732167
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~vanilla pytorch-1.3.0 builds~ with a bumped tensorboard-2.0 (incoming PR). Triggering a full dependency grid-sweep now with tests.

Looks like there is still an issue in the grid sweep. pytorch-1.3 will be delayed a bit.
