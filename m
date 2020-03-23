From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pandas: parallelize build
Date: Mon, 23 Mar 2020 05:37:53 +0000
Message-ID: <83004.c602396135@nixpkgs.nixlore.dev>
In-Reply-To: <83004@nixpkgs.nixlore.dev>
References: <83004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83004#issuecomment-602396135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, pytest_xdist doesn't work well on darwin, but we could also just make it parallel for linux
