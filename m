From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use upstream units for mdadm
Date: Thu, 25 Jul 2019 19:22:58 +0000
Message-ID: <65376.r266834479@nixpkgs.nixlore.dev>
In-Reply-To: <65376@nixpkgs.nixlore.dev>
References: <65376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65376#pullrequestreview-266834479
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, though I'm not sure if we need a separate `systemd.shutdownPackages` option. We could also just use any shutdown programs in `systemd.packages`.
