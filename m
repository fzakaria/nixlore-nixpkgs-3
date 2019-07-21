From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: allow configuration of net frontend and backend
Date: Sun, 21 Jul 2019 21:30:39 +0000
Message-ID: <65212.c513589210@nixpkgs.nixlore.dev>
In-Reply-To: <65212@nixpkgs.nixlore.dev>
References: <65212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65212#issuecomment-513589210
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding more context:

 * https://logs.nix.samueldr.com/nixos-dev/2019-07-21#2408864;

@cleverca22 bisected to 81d35a9d7ea9dab5949af5e8e2d2fcb6315b1b12 for the first commit making tests fail for `tested`. The failures happen for non-PXE tests.
